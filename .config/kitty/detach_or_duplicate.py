# If the current tab has only one window, open a new tab with the same cwd.
# Otherwise, detach the current window into a new tab.

from kittens.tui.handler import result_handler

@result_handler(no_ui=True)
def handle_result(args: list[str], answer: None, target_window_id: int, boss) -> None:
    window = boss.window_id_map.get(target_window_id)
    if window is None:
        return
    tab = window.tabref()
    if tab is None:
        return
    if len(tab.windows) <= 1:
        boss.combine('new_tab_with_cwd', window_for_dispatch=window)
    else:
        boss.combine('detach_window new-tab-right', window_for_dispatch=window)

def main(args: list[str]) -> None:
    pass
