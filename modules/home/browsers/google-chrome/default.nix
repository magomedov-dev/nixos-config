# Google Chrome: the only browser here with a decent built-in page
# translator — zen-browser stays the daily driver, this is for reading
# foreign-language pages.
#
# Note: the home-manager chromium module cannot declaratively install
# extensions for proprietary Chrome on Linux, so extensions are managed
# from the browser UI (they still live in the chrome profile).
{
  programs.google-chrome.enable = true;
}
