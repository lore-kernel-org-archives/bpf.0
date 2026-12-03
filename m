Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300180;
	b=1ln5pzEyCIJn0snbHOkwerREVDp9FhNS10YMfLd0xx13L5W6YytRfDle/k3ZeyWfkej2
	 6cL+q7YwSUmZVKI68b2/Ksyia+kPccSLU7Zsa509IzUGNrlS+0JkxgHg5KchzEJGVBhjU
	 9jtJClAKmRyX6Ys/WCDJk1xnPL9rB+CC6l69roQOVIHAQKt4VHVK46A+985YpHuRPHP4j
	 iwvsS/8L/rVSMIZDgNIzbyE05g+988P6eLsciGWfZAD+atxJThJ9vLDJnSU8F1oVzYQKt
	 sywgiAeKUGWxeGoOgke8DeUQLdchAwBJJdNYr9sgSsdSSGa31uBmGr6X2YlSUzRXYaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=byBQlUG0ynTOAEDkja+B8UmfOfLpSm8tMlAjxIdm0Ew=;
	b=0UNSrO4Vxt84KAJSzP49LzrJZWQ9tC5NUczBcWBzKocEf+btH084MGAF6Z4Jl2knPmef
	 eZVCM5LeuG4eTGaCTOQSG6E/zZe5I/ZzjIWV2E2e2yvP1fW5L9nteg9BCaprFbZPlSrAr
	 /dPlnw05NRO8/tm3AD8FAZQM7OJp2HNelEROS6w/y9hExL8LJ6+UneOxoqqffRVzFYFni
	 iVQfQuEzLWnH9gEn1Db51EPthW0m6/T2EnWt0+LwijdGEjVd7M9AXpurBM5y4zMijUWgd
	 0rcOy0c1cVW/UhHcwfFbv0QMK7itkgCgrfknl6JbeiIu9fo4sd5O6qJWdqp66+0afjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=GgBVZrIB;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="IC/K+Qem";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BB7606A333;
	Thu,  3 Dec 2026 12:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=GgBVZrIB;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=IC/K+Qem
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHST31839441;
	Thu, 3 Dec 2026 06:15:20 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=byBQlUG0ynTOA
	EDkja+B8UmfOfLpSm8tMlAjxIdm0Ew=; b=GgBVZrIBTfAMbFsscABsqNNXwtXdk
	wR7PAx5yFGBWsBjlcMG7i6eI11o9d0Tu8CV+p0k2Oi3aF25CXuZXZQDUfkkQq81M
	VHRgKcNfDWkGJFlD9duVP5rHzkWdM/OPDRVARzTtuV1S6Se8/7WynQs9hoR4RRv2
	cqqhYkq4H+8HZg/46+4fkCGryf8IumbkWu9QhInXspPfbwfgQ2nva9QLpMkY8Lot
	uQmGfXxj5vDL/50sizfZQViB2956xNZu8Q7Y4OqMgL6eQMV9EK+7qRoF3PhPAEya
	CKra2OjElVm1Yu++WIlwuoKWF5iB7aGjYsOxa8eiLSE2t+edCT22a47xA==
Received: from sn4pr2101cu001.outbound.protection.outlook.com (mail-southcentralusazon11012000.outbound.protection.outlook.com [40.93.195.0])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jb6c20gsc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 06:15:20 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OSOncWYB1nXlPX6qPV+2Nt2In/pc315KEAGBcBlfKdlI8pCeyBYkfa6XAF4NU9OONvKRX3VthDpQjK/Rgsbp3QqP6cKxoZ9aP/CUPeDYDR2nLawXEqVW5s2i8eu0elG9fHArCuuxEoNKJs7ZKG0Ar767cPZRsiAjuRhuotqrVjTXQfhj7Zijh3HacrBLac7fUgwZM2xanX9cX3JObg/kzXZGNtOr9Qn5ZQ9nujNweTGQg/dnRXu0lLyCfV9H2A/vXN7taQ0kQirDq0kw7txArzNWMd3myoPvwIt/0m7KHN5A91EWAlTjCOVv+3yRfdPlE9RlpLUXS8jdR+jRm0xSbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=byBQlUG0ynTOAEDkja+B8UmfOfLpSm8tMlAjxIdm0Ew=;
 b=WN2bwfidYhy+NOyEBCdxa3C7SWNtqxpUHWnwY9t+7a04JsPDqeyDGzZ++BZ4sTD8F8vk1tcHMWvduCxnfe6sajzreUcXZq2siJ0zBDhNHI/UlD7kBJ0krjhyOvoHUNJw3ZMu9HaBt3aPMViBqKE84GjlaHwYp8yo4nKKO2pUThj9a6BtBvCqrCc6OzLGmHo0q9nAGOiD/Hlx15upDcmEtEVKwojKQuImgr7kEEilPUoBPK4Fj2vXahfDzRnP/YqGLEsx5fmDiUiYTTy5K+huZSGNryIm5hzwITv072dSWoJmqQuroXu0gwx2Ajs2/qjnzOXsEyMe/s2KkUqS1bTArg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=suse.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=byBQlUG0ynTOAEDkja+B8UmfOfLpSm8tMlAjxIdm0Ew=;
 b=IC/K+Qems1OiEA+yD7Bq6q7TwP1Hh/F+kmT8QjBDmCBltM3NmkphJ3Jn+jd3Xh1SVq6x+xfo77widNyAQ1v72y0ofw8qVIsOZBzbc8mVgNDRs8JUBzRGfAbiJ1aB01/j8QsLVPQZt0s2z06GfthE0lFPV8RuQOOlJOteZLg9GFE=
Received: from PH7P220CA0039.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32b::26)
 by DS0PR10MB7066.namprd10.prod.outlook.com (2603:10b6:8:140::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 12:15:11 +0000
Received: from PH3PEPF0005961B.namprd05.prod.outlook.com
 (2603:10b6:510:32b:cafe::9a) by PH7P220CA0039.outlook.office365.com
 (2603:10b6:510:32b::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 12:15:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 PH3PEPF0005961B.mail.protection.outlook.com (10.167.243.25) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 12:15:10 +0000
Received: from DLEE210.ent.ti.com (157.170.170.112) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 06:14:52 -0600
Received: from DLEE211.ent.ti.com (157.170.170.113) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 06:14:52 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE211.ent.ti.com
 (157.170.170.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 06:14:52 -0600
Received: from fllv0122.itg.ti.com (fllv0122.itg.ti.com [10.247.120.72])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3CEqvJ3528785;
	Thu, 3 Dec 2026 06:14:52 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by fllv0122.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6B3CEoOi011898;
	Thu, 3 Dec 2026 06:14:51 -0600
From: Meghana Malladi <m-malladi@ti.com>
To: <marco.crivellari@suse.com>, <kees+treewide@kernel.org>,
        <laixiangwu@cmss.chinamobile.com>, <philippe.schenker@impulsing.ch>,
        <haokexin@gmail.com>, <devnexen@gmail.com>, <horms@kernel.org>,
        <m-malladi@ti.com>, <sdf@fomichev.me>, <john.fastabend@gmail.com>,
        <hawk@kernel.org>, <daniel@iogearbox.net>, <ast@kernel.org>,
        <pabeni@redhat.com>, <kuba@kernel.org>, <edumazet@kernel.org>,
        <davem@davemloft.net>, <andrew+netdev@lunn.ch>
CC: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
        <linux-arm-kernel@lists.infradead.org>, <srk@ti.com>,
        Vignesh Raghavendra
	<vigneshr@ti.com>,
        Roger Quadros <rogerq@kernel.org>, <danishanwar@ti.com>
Subject: [PATCH net-next v2 0/2] net: ti: icssg: Multi-flow RX and ethtool RX flow classification
Date: Thu, 3 Dec 2026 17:44:30 +0530
Message-ID: <20261203121447.2605779-1-m-malladi@ti.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH3PEPF0005961B:EE_|DS0PR10MB7066:EE_
X-MS-Office365-Filtering-Correlation-Id: 30315e0a-80d0-4a1a-76b6-08df513713e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|82310400026|376014|36860700016|23010399003|1800799024|6133799003|261009223027099003|3023799007|13003099007|921020|18002099003|56012099006|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	PcLLI7cFCaYW2/Hr4POKFoSH8uCgHzf443UD1gA75IR7Ze5Zg5IAShitSwBVSGbGB6qGVtA4Vb5dFX0miPzsVw1ieOQQZM/dwrhjFXR0x3wykNswPt3n2Ddrr448AgKtaEeY7YraU0bIyg+lRSJ/PXkmJmcHlQuv3O73kWxKvVIz1gV+MbP3bZs7r+8ZGselcJP74IFskBC0YdaBqcOKq7qGzzJhGHzGcNu34hfj4aF0UtoCPpVhYuYl/QqffSvKcF+36YIaQK8Ns7ch/1rL0N96nzA21EXxTI7ll98670+cMhamxUEYN2ieupRvu/IcHSZY4E1pSURD71L/N2gF8UFeDQUPKjjmreaVO48IG8qtGfDc2QuC3Fa/sOzyKbKVMGgVWS36cG3xX3Gac8tzvz8yk98LEEHsD+izh7504e1455SAcD8enpAVTJau9x+9Kmt7Xnx5UBC/hxZ9fsCOzSMa9CFI/AB+vxvA+WYIM4dvnySEYyrsQOvAvHsK6/ScFux32/CksBQu9cn9mfsLy7dH+jq9OJvucZXUzGJmzhExF05B+NhSRmNCUgWaK6TDkh64yhDRVPgpruRKt83AttAlUTImOtttareHOcdZ5l4WuBk5JEJJ0awLaqjqt8KnE1vgtWy6SFRbdOoBdiAnP+WXhRVAclg0qjq1IyPH+ZvcyMCDdfFccDPi6KT8mKujZw7SAlfQMuR8Yl2Bpkcekg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(82310400026)(376014)(36860700016)(23010399003)(1800799024)(6133799003)(261009223027099003)(3023799007)(13003099007)(921020)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uMjyrCHSCU0kN3z339BMQMVIoSbGjCIx0O5zXi7DZ+WajRrJFzduEgHHPyUAiXiWfWOX3llFmkinwKb9RfuoKCn7OsjNdgHHea1zdx6y9BebF5kiLt5v8bnZ6URq4lHBVdx/29gK4U3V9OzdfRYB4yqdfIcN+VTlOBepm2ktpikDz8hwryJAdigazh7PidHhHGqLlfnEq8oz9L/5U402UvuJdJRPcFRkCy5BGr83LSpDtMMXW4N7hiFI9iXa1WvDiALCpR707dGSyLQPHvuFdXM31kHkTRNAEpGBoQ58XkkSHpBmuDVorbvxKsCdBUyizPZ3mLJErGmL7QrhOIFmDREq+a9zSDFZOLrvI4aigyRkxVyQcLjQzkPBbAMyy2x/6Zr2vCtrEVMs98W+fWuLlgTC458OQBuHOOXJXHvpdQxKy7po45bdNhvvposqSDLI
X-Exchange-RoutingPolicyChecked:
	cmOtJOHHJcN9UGyd0obauXC+qaR8d4KtruzBjx2qaRuX4ma0gIEV7wzSId9/0colcdSly7hobgT3khiwug7Oi+HugLeibMs2aSi/XhjjqB9oOJpnDDBQQCOWyxmXV5XlFeoQfigb6y+MJQZfLTtjKVulzhKwjbfjqTan0jJJVRrjqSEBnx46lGpUdbnCgTAD13ldrCLx9PeW+oQxZEzKqRtdoulvVWzlUrw41OM1YnVAsQp3ROa5WN2NYzAu6N6jpl4Qu8w5IDHqyjW1fG7qqSR4qu6toNpUur7PGaRk0PeT5FLpgipmhEUScrKZz5fCXQu7Xx7xAUyOWrWSf1eZpg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:15:10.7800
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 30315e0a-80d0-4a1a-76b6-08df513713e5
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH3PEPF0005961B.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR10MB7066
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX5btqotJKPN9b
 cFRY8pZzd1n5CFuTbBtAm83IykDW4NXg6UmqghD3Ie758yVKCao48btTIUDA5AWpeEbapK5zftS
 CVyoLCWHR+nPTVfmPi/OJjSt9dWWaAEL2iQxm1tKIVfsw8S0SQCwuVGRF0EuORyVZXaMrYVV/Lb
 abeBpHFx6bmBUabvhFGP5l2VOtMGFoKQNPsFBwaxp1JKrHLmsGWEJHgluWYvltKDFhS65LTOd9h
 2OuIEd++8G7a39pR6sOA8eF5cFmzgNFCKAxELY+c6toyIr7F0KLHbLOe1N7YdAu1sKsSCKKGSad
 RSe5gnzTd6Z23xrb0o5BkYJZCKcwKw1OKcUhui7UeXbEylI/WJNKbYd2gSExeD7Z1mA/eoxs8OS
 AHVDJXI19u/HB/zOlQ3FYCWMLRs7RErvukAlHb+/BZPeiT5Pwp7zprkyxTpA/4Shqc7Xq6f9iuo
 6MKIdVhcyo2J3UJfvcw==
X-Authority-Analysis: v=2.4 cv=eLOGH3p1 c=1 sm=1 tr=0 ts=6b115d58 cx=c_pps
 a=PXpErafpzP6WDESZDYpOyA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=aIMHsmKe8IOObArol7sA:9
X-Proofpoint-GUID: buJ4hvAfb7Y32Ba4Redm2_1CG1Ib1ZAb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX1yXjQ6lSKefl
 6TyonoMQekXQQ0Hmw1hEvAr/YBVqXVxpiTz6c/s3rA+P1sNB+i3cxq/fJzSthKMo6Qpqp45aVml
 2RUYL0Nx13rHBjXqUHsP7zbsy1TueIw=
X-Proofpoint-ORIG-GUID: buJ4hvAfb7Y32Ba4Redm2_1CG1Ib1ZAb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

This series adds multi-flow RX support to the ICSSG ethernet driver and
exposes it via ethtool RX flow classification (rxnfc).

Patch (1/2): restructures the driver to support up to 8 independent RX flows
per EMAC interface. Each flow gets its own NAPI instance, IRQ, hrtimer,
page pool, and XDP/AF_XDP context while sharing a single UDMA channel and
descriptor pool. AF_XDP zero-copy is updated to track per-flow pools via a
bitmap, and per-flow page pool recycling is fixed by storing the flow_id in
prueth_swdata.

Patch (2/2): adds ethtool ETHTOOL_SRXCLSRLINS/SRXCLSRLDEL/SRXCLSRLALL support.
Rules match on EtherType (ETHER_FLOW) and steer matched frames to a
user-specified RX queue via ICSSG FT3 hardware content filters and the
16-entry classifier table. The classifier N result maps directly to UDMA
flow rx_flow_id_base+N, so queue steering takes effect in hardware without
per-packet CPU involvement.

Tested on AM64x EVM (SR2), both eth1 (PRU0/slice0) and eth2
(PRU1/slice1) with 8 RX flows. Verified via /proc/interrupts IRQ deltas

v1: https://lore.kernel.org/all/20261118184729.2302130-1-m-malladi@ti.com/

Meghana Malladi (2):
  net: ti: icssg-prueth: Add multi-flow RX support with per-flow NAPI
  net: ti: icssg-prueth: Add ethtool RX flow classification support

 .../net/ethernet/ti/icssg/icssg_classifier.c  | 440 +++++++++++++++++-
 drivers/net/ethernet/ti/icssg/icssg_common.c  | 391 ++++++++++------
 drivers/net/ethernet/ti/icssg/icssg_config.h  |   7 +-
 drivers/net/ethernet/ti/icssg/icssg_ethtool.c |  82 +++-
 drivers/net/ethernet/ti/icssg/icssg_prueth.c  | 378 +++++++++------
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |  97 ++--
 .../net/ethernet/ti/icssg/icssg_prueth_sr1.c  | 303 ++++++++++--
 7 files changed, 1308 insertions(+), 390 deletions(-)


base-commit: 612848d37e68b858e15815175f1c5e609e09d719
-- 
2.43.0

