use std::ffi::OsString;
use std::fmt;
use std::process;

#[derive(Debug, Clone)]
struct HostnameError(String);

impl fmt::Display for HostnameError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "{}", self.0)
    }
}

impl std::error::Error for HostnameError {}

fn main() {
    match resolve_host_name() {
        Ok(host) => println!("{}", format_greeting(&host)),
        Err(err) => {
            eprintln!("Failed to resolve host name: {}", err);
            process::exit(1);
        }
    }
}

fn resolve_host_name() -> Result<String, HostnameError> {
    let host = hostname::get().map_err(|err| HostnameError(format!(
        "unable to query host name: {}",
        err
    )))?;
    normalize_host_name(host)
}

fn normalize_host_name(value: OsString) -> Result<String, HostnameError> {
    let normalized = value.to_string_lossy().trim().to_owned();
    if normalized.is_empty() {
        Err(HostnameError("resolved host name was empty".into()))
    } else {
        Ok(normalized)
    }
}

fn format_greeting(host: &str) -> String {
    format!("Hello {}", host)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn formats_greeting() {
        assert_eq!(format_greeting("example"), "Hello example");
    }

    #[test]
    fn normalizes_hostname_trimming_whitespace() {
        let os = OsString::from(" example-host \n");
        let normalized = normalize_host_name(os).expect("normalization should succeed");
        assert_eq!(normalized, "example-host");
    }

    #[test]
    fn normalize_hostname_rejects_empty() {
        let os = OsString::from("   ");
        let err = normalize_host_name(os).expect_err("empty hostname should error");
        assert!(err.0.contains("empty"));
    }
}
