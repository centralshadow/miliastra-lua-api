import * as vscode from 'vscode';
import * as path from 'path';
import * as fs from 'fs';

/** 标记本工作区是否已完成注入（写入 globalState，避免重复提示） */
const INJECTED_KEY = 'genshinUgc.injectedWorkspaces';

export function activate(context: vscode.ExtensionContext) {
  const channel = vscode.window.createOutputChannel('Genshin UGC Lua');
  context.subscriptions.push(channel);

  // ---------- 命令：重启 Lua Server ----------
  const restartCmd = vscode.commands.registerCommand(
    'genshinUgc.restartLuaServer',
    async () => {
      await vscode.commands.executeCommand('lua.restart');
      channel.appendLine('[info] 已请求重启 Lua Language Server');
    }
  );
  context.subscriptions.push(restartCmd);

  // ---------- 激活时尝试注入 library ----------
  context.subscriptions.push(
    vscode.workspace.onDidChangeWorkspaceFolders(() => injectLibrary(context, channel))
  );
  injectLibrary(context, channel);
}

/**
 * 把插件自带的 library/ 目录追加到 Lua.workspace.library，
 * 使 lua-language-server 加载 ugc_api.lua 定义文件。
 */
async function injectLibrary(
  context: vscode.ExtensionContext,
  channel: vscode.OutputChannel
) {
  const config = vscode.workspace.getConfiguration('genshinUgc');
  if (!config.get<boolean>('injectLibrary', true)) {
    channel.appendLine('[info] injectLibrary 已关闭，跳过注入');
    return;
  }

  const luaConfig = vscode.workspace.getConfiguration('Lua');
  const libPath = path.join(context.extensionPath, 'library');

  // 校验定义文件存在
  if (!fs.existsSync(path.join(libPath, 'ugc_api.lua'))) {
    channel.appendLine('[error] 未找到 library/ugc_api.lua，插件包可能损坏');
    return;
  }

  const injected = context.globalState.get<string[]>(INJECTED_KEY, []);
  const wsKey = vscode.workspace.workspaceFile?.fsPath
    ?? vscode.workspace.workspaceFolders?.[0]?.uri.fsPath
    ?? '(single-file)';

  try {
    const current = luaConfig.get<string[]>('workspace.library', []);
    if (!current.includes(libPath)) {
      // 写入全局设置，对所有工作区生效且不污染用户项目
      await luaConfig.update(
        'workspace.library',
        [...current, libPath],
        vscode.ConfigurationTarget.Global
      );
      channel.appendLine(`[info] 已注入 API 定义: ${libPath}`);
    } else {
      channel.appendLine('[info] API 定义已在 Lua.workspace.library 中');
    }

    // 首次注入成功后，提示重启 Lua Server
    if (!injected.includes(wsKey)) {
      await context.globalState.update(INJECTED_KEY, [...injected, wsKey]);
      if (config.get<boolean>('promptRestart', true)) {
        const choice = await vscode.window.showInformationMessage(
          'Genshin UGC Lua: API 定义已注入，需要重启 Lua Server 生效。',
          '立即重启',
          '不再提示'
        );
        if (choice === '立即重启') {
          await vscode.commands.executeCommand('lua.restart');
        } else if (choice === '不再提示') {
          await config.update('promptRestart', false, vscode.ConfigurationTarget.Global);
        }
      }
    }
  } catch (err) {
    channel.appendLine(`[error] 注入失败: ${err}`);
  }
}

export function deactivate() {}