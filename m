Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043435;
	b=R8HE0lEOCwr90yQuntYmdQE1qSq6krPrW/54sDsNdpIe1ThVuC4TJSGFz0YDUTXAvRpy
	 9YLacTENfA306sDfYTmpSuQn37i+4KjvGdPftMBryr1cVj66CIOJKp2Jl7vNQ8i04Ds0a
	 LVnIC5ctH6an518NIHwy6Dn043QJfmOwf+wNA71eZLT6Cg3moXxodhXvE/09ALavgzl5i
	 E9+gt0FXp2vlht3yEjOh29eLeCNt0sMMqoY3u2YLb/M4T5C2CGRqBm1t4N+b4DLssxxpV
	 zMZ5VUE7eEftA3xD1byuFIcYcRmcingVfVlfx1Wkg6Mth1yCwbo+AhQ4YNYm4HY+LJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043435;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JXi55yLIONhPnf1ydedYPj2w7pauzKZ0WEhIyrhLjXs=;
	b=jYvxlwHbUGdvUvEDVftr29OAfF0KWqDgtIup04db+BQOgusubsRD8hfIlNS57WBfq+WC
	 2cVf7zgwSlohesU/w8AZb7ZXW+DbEIjO45VYMpG6Ur+cYUoghgrmUijFKvWQKjidLa7/O
	 oFOy12SzTZaGTDObDbq64nUAWTroBoMSVcazVX9F1eob41SW+RF0fnB5JRbG2r+iouKLp
	 0CFJ1M9rpRrF3bRJsk2c1aA4e8Wb4hieMNi5+bbP+gO6beS6ee+6d52k7FejWsNEjkCMr
	 aEJ/uPmHYLkiGgKOvR1VpKX0wSguKRXrknKZrwPSCKlvcgNQbhfEBjbVGmWrwv7apTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=WiAxQCsr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.55
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011055.outbound.protection.outlook.com [40.107.130.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BF9606A332;
	Mon, 30 Nov 2026 12:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BF9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=WiAxQCsr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lmc3ABDXn0tuz3moPeIBmc2nHTAEvNVr9KDL4pz6hsAD7cLjBeMy9jEv3DGlR9I4ftLoqeej9Yvqb2VpONTAxhQZYbFPxw+Qk0sTVUOqCHJsXeE93vheq0Wk/58QLDm9InagkYiK/JALUTABHY0ukvI1fL51Q5chie5DtmlCIwQWq18JnKQiYuh7AlPTl5XLKjA6U2rO1M4A/j6tpE74/exLJQDxhyt8Vo8prAJ4qiyNSal+O9KhrSwKfB3opbVDKFqxr5hY1L9TSqKmE7+5mfLj+funec3m0Go+M0LoEH53qWOpaqmC6CSKck/YFTLl+CG3Gb4HoJrqn5GXd6LrvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JXi55yLIONhPnf1ydedYPj2w7pauzKZ0WEhIyrhLjXs=;
 b=xyimuCW3MOdGBnSX3errVCJmi/uyjmd3XrtKVerr9/H35mt+E4Q9HSVgQ46Qiq8Ns1UJR2qo7ha4yjgmqFzMEgN1VQGRYt3YkR82kjso6kHqT6RRDzQyJTZHp/h3p6NFRQgKKCtkSzvzG5VSbO/7OkRADCHPgAkAw/Z/ALOEsbvs/hYuCebCsd1isr1dzmxs/4n8DQY9uuuas1oEnwPINLqjTQlF9JMZG0ZYVmba3Wmib5e/CHPU8U19YsTYfLH9Xiqq/VSg5secwAI7wFINeKvCRMff/rm5xWLp3DO/6/wS+4VzwnWcr0I4vaP8wh4MRH6m3rpv6c98xXHVBbA+aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 131.228.2.29) smtp.rcpttodomain=apple.com smtp.mailfrom=nokia-bell-labs.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none
 header.from=nokia-bell-labs.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JXi55yLIONhPnf1ydedYPj2w7pauzKZ0WEhIyrhLjXs=;
 b=WiAxQCsrX3ZTU6SAUB+6ZtyUsIX+RfYbAD8vjs04V1Ict1dNGMPJ9mTTo6l7LXRgvf2XgXz7IN67XtOiZbVNcZUTFVDjdU5qzJ0hdnIQ3ARojgTiWjQknMkhnIsppfSmRMq98pzgZy+GaXm0sMjVq/3k9MJnTwtaIlbNeyhQHvHrk0Oomt/76sAZ1/v8oiS3Zhz67YzB4YrEUSWR4AVia6+GB/GcRoZgWdTOfOXwh8xtnKnLKF8uBmw+qzKEDh4unLJ4lpTobUTaaIk80+VZIfIrlOBCYq7TsYm4AfjcXD0EOPUOxxvpGi6THbXukhNiVmIyZYQRg0goZukWMigN8w==
Received: from BE1P281CA0040.DEUP281.PROD.OUTLOOK.COM (2603:10a6:b10:22::13)
 by VI0PR07MB11621.eurprd07.prod.outlook.com (2603:10a6:800:2f0::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:57:02 +0000
Received: from WA1PEPF00009B38.eurprd05.prod.outlook.com
 (2603:10a6:b10:22:cafe::14) by BE1P281CA0040.outlook.office365.com
 (2603:10a6:b10:22::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Mon,
 30 Nov 2026 12:57:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 131.228.2.29) smtp.mailfrom=nokia-bell-labs.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none header.from=nokia-bell-labs.com;
Received-SPF: Pass (protection.outlook.com: domain of nokia-bell-labs.com
 designates 131.228.2.29 as permitted sender) receiver=protection.outlook.com;
 client-ip=131.228.2.29; helo=fihe3nok0735.emea.nsn-net.net; pr=C
Received: from fihe3nok0735.emea.nsn-net.net (131.228.2.29) by
 WA1PEPF00009B38.mail.protection.outlook.com (10.167.242.37) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 12:57:01 +0000
Received: from sarah.nbl.nsn-rdnet.net (sarah.nbl.nsn-rdnet.net [10.0.73.150])
	by fihe3nok0735.emea.nsn-net.net (Postfix) with ESMTP id 244362114B;
	Mon, 30 Nov 2026 14:57:00 +0200 (EET)
From: chia-yu.chang@nokia-bell-labs.com
To: emil@etsalapatis.com,
	martin.lau@kernel.org,
	ast@kernel.org,
	kafai.wan@linux.dev,
	bpf@vger.kernel.org,
	willemb@google.com,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuniyu@google.com,
	ij@kernel.org,
	ncardwell@google.com,
	koen0607@gmail.com,
	g.white@cablelabs.com,
	ingemar.s.johansson@ericsson.com,
	mirja.kuehlewind@ericsson.com,
	cheshire@apple.com,
	rs.ietf@gmx.at,
	Jason_Livingood@comcast.com,
	vidhi_goel@apple.com,
	Mike_Rudolph@comcast.com,
	Jeff_Howe@comcast.com,
	srichard@netapp.com
Cc: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>
Subject: [PATCH net-next v5 0/4] TCP Prague preparation series
Date: Mon, 30 Nov 2026 13:56:54 +0100
Message-Id: <20261130125658.20292-1-chia-yu.chang@nokia-bell-labs.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF00009B38:EE_|VI0PR07MB11621:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cff04a6-b2bd-4bb4-91ac-08df4ee16d4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|82310400026|36860700016|1800799024|11063799006|261009223027099003|18002099003|3023799007|921020|10067099003|56012099006|261102130727099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	WTKJ4/IBgHl1V1rIWDXd1e7KPxhLZFjBfekQ/nKxRHXvimJU1oT20XNbQc92mvBfarf9nbwwwhrTjMx0ku4jhuCQI7SF8Z9dwmsVtGcAG3MLEbQjS9e//wjmUPtpCGCK5A9KHM1M8ZYkSoEvzW18RJfuu6bw1Cn3CDoVi7lF8aAwIcAPPJNy/flP1Zf3Zs/gHhmjzarr8ssiaaljONLbUM2evfr/miEH4f3fFLVjDhgECj5x7qofhvsuPhQ2A+MXGofAHlPXiN5/l5rTSXlOg0hDWGVl1+JgaSu7kh5Vgy5xetOP2Il5KxBHa3SduOOGHAydEa4n0so1EQU6A0Bm1dqj3MbqNgmC8Xcp2duoUVOm2KOjD2znuJQbK0p/YoylvpKpX/7CmEDNqy6GpAUy9TrBQBgZnYQ8NlzvE+rz8d+4VYmABQutmnbdfDIJOkmiHw3OYBTMuq2fOt0BenhPhPdcJobAismSFVL2FGQt83NbfdfHuwZNDNJpKAq0Mef6XF9pqlv+CUab3ni6hfwdLDOq6t8AWiP11WiJn1UYL/h94MNInc0YY/78Q5wGfFJqEJfgRO0Nw9NJaoGsy+0vXjt8EtQo3fh63KKu5V8AUtKgpFKAiLlev+nJX8yipTgQjQwOHq3mEXUoB/PCV3DWIhk25ramRyKS8nEiJsUWUjdZHw41y+VRTZK/ZPYENg26kEWlsXciwMsy+oF5bvAqKsrBBLFjVpo8Ev1ZJtUo7riyRClMUJ0Xx5SKrJkxDl8X
X-Forefront-Antispam-Report:
	CIP:131.228.2.29;CTRY:FI;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:fihe3nok0735.emea.nsn-net.net;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(82310400026)(36860700016)(1800799024)(11063799006)(261009223027099003)(18002099003)(3023799007)(921020)(10067099003)(56012099006)(261102130727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jZnymyNu+ccfkWaLMXtwZcdFLX2ZQCILuCzwjVJG4SO/zZjH9bQbo+kSl+Q5+HspjczPkGN8EWbqmpbKUqPSMuOuzZheKSTAng7yJ8bOPyF13OM/9A8uEzBkjJ4fs+dkCIrIB9ME6aecf1B16yikWP63aFsoWn1GSdW2A5GxTPNb/MgKwB9riZ4Q9X4PKQwfndefP4FOGw0vCW3E/+zC3EI1851SzEFY3ZPFqzOmh9PS4j271t3razYd03y0D3Xq44goxyiTMhMP7ufyJuasQ1taixNoOysC9w5Oq8h4mZQm/KKrEXjZyz+aGG6QCfe8q5ciBkNBkxTzGOAc5oqHvepYH88kpIvBF0ZmznS4JKh+Y0pkLyPeMqe6Zmy5uKP6KGy5X7ct4ynKndno9/VqkYkwRkHt+AnMwVNqUVDtEW9GoFeG8ZCJKolu5aUh9sMp
X-OriginatorOrg: nokia-bell-labs.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:57:01.7194
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cff04a6-b2bd-4bb4-91ac-08df4ee16d4c
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=5d471751-9675-428d-917b-70f44f9630b0;Ip=[131.228.2.29];Helo=[fihe3nok0735.emea.nsn-net.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-WA1PEPF00009B38.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR07MB11621

From: Chia-Yu Chang <chia-yu.chang@nokia-bell-labs.com>

Hello,

Please find v5 of the TCP Prague preparation series. TCP Prague will
be submitted as a follow-up series.

This series includes:
(1) Export CE information in rate_sample through acked_sacked_ce;
(2) Rename the ECN transmit helper to better reflect its behavior;
(3) Add TCP_ECN_SEND_ECT_1 to allow congestion control modules to select
    ECT(1) after ECN negotiation;
(4) Add an MSS ceiling callback to allow congestion control modules to
    limit tp->mss_cache.

Changes since v4:
- Rebased onto the latest net-next tree
- Clarified acked_sacked_ce semantics for AccECN and RFC3168 ECN
- Added detailed documentation for ECN transmit helpers
- Clear TCP_ECN_SEND_ECT_1 when switching congestion control modules
- Move mss_ceiling() handling to tcp_sync_mss()
- Document mss_ceiling() semantics and add reference material
- Add BPF support for mss_ceiling()

Please refer to the changelog in individual patches for further details.

Best regards,
Chia-Yu

---
Chia-Yu Chang (3):
  tcp: rename ECN transmit helper function
  tcp: add TCP_ECN_SEND_ECT_1 flag for congestion control
  tcp: add MSS ceiling callback for congestion control

Ilpo Järvinen (1):
  tcp: export CE count in rate_sample

 include/net/tcp.h     | 15 ++++++++++++++
 include/net/tcp_ecn.h | 47 +++++++++++++++++++++++++++++++++++++++----
 net/ipv4/bpf_tcp_ca.c |  7 +++++++
 net/ipv4/tcp_cong.c   | 16 ++++++++++++---
 net/ipv4/tcp_input.c  | 36 +++++++++++++++------------------
 net/ipv4/tcp_output.c | 29 +++++++++++++++++++++++++-
 6 files changed, 122 insertions(+), 28 deletions(-)

-- 
2.34.1

