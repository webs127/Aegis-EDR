List<String> tabs = [
  "Dashboard",
  "Live Monitoring",
  "Devices",
  "Users",
  "Policies",
  "Settings",
];

// Backend API host (set to your machine's LAN IP for testing on a physical device)
const String apiHost = '10.127.60.75';
const int apiPort = 5500;

List<String> overviewData = [
  "Overall Risk Score",
  "Active Endpoints",
  "Critical Threats",
  "Compliance Rate",
];

List<String> livedata = [
  "Active Threats",
  "Online Agents",
  "Events / Minute",
  "Avg Risk Score",
];

List<String> dataColumns = [
  "DEVICE NAME",
  "USER",
  "PLATFORM",
  "RISK SCORE",
  "STATUS",
];

List<String> livedataColumns = [
  "Severity",
  "Timestamp",
  "Device Name",
  "Event Type",
  "Action Taken",
  "Details"
];

List<String> riskDataColumns = [
  "Policy Name",
  "Scope",
  "Enforcement Mode",
  "last Updated",
  "Status",
  "Action"
];

List<String> userAccessColumns = [
  "o",
  "User",
  "Role",
  "MFA Status",
  "Status",
  "Last Active",
  "Actions"
];

List<String> devicesColumns = [
  "o",
  "Device Name / IP",
  "User",
  "OS",
  "Risk Score",
  "Status",
  "Last Seen",
  "Actions"
];

List<String> livemonitoringfooter = [
  "Critical attention needed",
  "98.5% uptime",
  "traffic volume normal",
  "Moderate Organization Risk",
];

List<String> livemonitoringheader = [
  "Active Threats",
  "Online Agents",
  "Events / Minute",
  "Avg Risk Score",
];