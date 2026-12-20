import std;
import integration_jira from "..";

fn main() {
    // 01: valid Jira issue lookup
    let r = integration_jira::find_issue("KENSE-42", 200, 0);
    assert(r.ok && r.found && r.retry_after_sec == 0);

    // 02: diagnostics for bad key, 404 not found, 429 rate limit
    let e1 = integration_jira::find_issue("kense-42", 200, 0);
    assert(!e1.ok && e1.rc == 1 && integration_jira::jira_diagnostic(e1.rc) == "invalid_jira_issue_key");
    let e2 = integration_jira::find_issue("KENSE-0", 200, 0);
    assert(!e2.ok && e2.rc == 1);
    let e3 = integration_jira::find_issue("KENSE-99", 404, 0);
    assert(!e3.ok && e3.rc == 2 && integration_jira::jira_diagnostic(e3.rc) == "jira_issue_not_found");
    let e4 = integration_jira::find_issue("KENSE-99", 429, 18);
    assert(!e4.ok && e4.rc == 3 && e4.retry_after_sec == 18 && integration_jira::jira_diagnostic(e4.rc) == "jira_rate_limited");

    // 03: alphanumeric project key
    assert(integration_jira::find_issue("P2P-100", 200, 0).ok);
    // diagnostic coverage
    assert(integration_jira::jira_diagnostic(0) == "ok");
    assert(integration_jira::jira_diagnostic(1) == "invalid_jira_issue_key");
    assert(integration_jira::jira_diagnostic(2) == "jira_issue_not_found");
    assert(integration_jira::jira_diagnostic(3) == "jira_rate_limited");
    assert(integration_jira::jira_diagnostic(99) == "unknown_jira_error");
    assert(integration_jira::jira_diagnostic(-1) == "unknown_jira_error");
    // edge coverage
    let e5 = integration_jira::find_issue("KENSE-99", 500, 0);
    assert(!e5.ok && e5.rc == 2);
    print("E2E OK");
}
