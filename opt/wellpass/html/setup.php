<?php
$hostName = gethostname();
$hostIp = gethostbyname($hostName);
$server_ip = shell_exec('hostname -I');
?>
<h2><strong>WellPass Monitor Station Setup Page</strong></h2>
<p>Looks like you're setting up this monitor station for the first time, so lets get you started on getting things running.</p>
<ol>
<li>Let's get the UniFi controller's IP address</li>
<li>Make sure that you have the credentials handy.</li>
<li>Connect to the monitor station via SSH to this IP address: <?php print "$server_ip"; ?></li>
</ol>
