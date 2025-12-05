(() => {
  const links = Array.from(document.querySelectorAll("a[href*='artist' i]"));

  const users = links
    .map(a => ({
      username: a.textContent.trim(),
      href: a.href
    }))
    .filter(u => u.username && u.href);

  const uniqueUsers = Array.from(
    new Map(users.map(u => [u.username.toLowerCase(), u])).values()
  ).sort((a, b) => a.username.localeCompare(b.username));

  console.table(uniqueUsers);

  const hash = Math.random().toString(36).substring(2, 10);
  const header = "username,href\n";
  const rows = uniqueUsers.map(u => `${JSON.stringify(u.username)},${JSON.stringify(u.href)}`).join("\n");
  const csv = header + rows;

  const blob = new Blob([csv], { type: "text/csv" });
  const url = URL.createObjectURL(blob);

  const a = document.createElement("a");
  a.href = url;
  a.download = `artists_${hash}.csv`;
  a.click();

  URL.revokeObjectURL(url);
})();