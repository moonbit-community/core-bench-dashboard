///|
/// The toolchain that ran the benchmarks, one line per component.
pub async fn get_moon_version() -> Array[String] {
  let result = @process.run(
    "moon",
    ["version", "--all"],
    stdout=Collect,
    stderr=Collect,
  )
  if result.exit_code != 0 {
    let message = result.stderr_text().trim().to_owned()
    let detail = if message.is_empty() { "" } else { ": \{message}" }
    fail(
      "moon version --all failed with exit code \{result.exit_code}\{detail}",
    )
  }
  let lines = []
  for line in result.stdout_text().split("\n") {
    let line = line.trim().to_owned()
    if !line.is_empty() {
      lines.push(line)
    }
  }
  lines
}
