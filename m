Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796300180;
	b=3rWG+21c9KNw9G3Gnfht0AGja81ZNXqvdib0wJAK/D+kRVoft70i0qWF08OH7m2cYQPq
	 QUTFTnx20nwGBRKwFAJlGdXOWh2kCAbKDn2UgatRKcukQvZvEjfTn/oH06scpDOo7iVqN
	 GtXCxE4FgZisDZrt7P3g031fVR/Br1Mtf1Q60p2UEFZw2Oomr+lVoUjRUnlzQmC7E48b0
	 J+7i9IXyT6apse7kpAVwzCkBSygDU7Gfz58idOc6v3vLWRpeWltO79OpJBks4z9O+XcKV
	 cNkXT0SGru79oSZlhEnG7fGO5SnvMjPvBELVcSwdXyLZJ6To5uen9avvtrgjciWESjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mpng8Bnr5U1GzeYCrsjaPPLvJwf0KnNk/T2Ngy8estk=;
	b=fJk5H9Vl/gOG4yc+iJHt9mVE9rb1vTJvE1Njk5JtfrLJTYWbFABOvK+zYHkqvfhOS/sn
	 R0zKEqauLkinYIHh3wHiRu7icew0zooxfcOfwtehNyVPGP7LcWzgJneu8TNlFrvmqUDrU
	 9ZQk8aNm+QwmZeoYpx6cyHX2ozR4gPOpBvbe7ppwD9w2AvhbwUEnCGuceQYx/Zsc6j5RA
	 Uh7R1nwLCbJ8xjIjrBXVm4RK+BszBcEhKYtRrM4gnP/l0vkvIcLnUe9C9q9kUesIRkepS
	 Od2NSccVQrNUeLklvsY1rZgFIx011/JHzh4Z4RhPFtmj0RzMDC8gwwozOBc9whuWXjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=V5OrDV7c;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=U2LHhqMd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4DC606A33C;
	Thu,  3 Dec 2026 12:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4DC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=V5OrDV7c;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=U2LHhqMd
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHxtf1063023;
	Thu, 3 Dec 2026 06:15:33 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=mpng8Bnr5U1GzeYCrsjaPPLvJwf0KnNk/T2Ngy8es
	tk=; b=V5OrDV7cvtLCrTUbc6PdZTjd0dEWAxSZSkdgV8r1C68juq1Cw1htHdTR9
	pqZHYGpxcm6aqNr77E7spD0PsaYJHHCW9Mh0Xc4KHEIl3tLOoPg7ITdjXjclBliq
	PyTmkuTnUSPJNOgDBmuScz8u9AAyiWJR3Q0xTb4yzqHvXkB9PZVtmoqWIg3lm0C3
	jieEz9H8pFaSDAZRN9GHETNVH+PHoqKzZl4M5nVfN8eDs3Ok2W9y/WmwTSx9wpZ9
	nNr8phGqtYNdc7Qg7xt6bLmloaEeJFuGdM9AYPR4cBWiMFbHeeYBzu4YXO8OU6kp
	6/F0bw5YzXRttArKHfd/Qm3RaOEtw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013001.outbound.protection.outlook.com [40.93.201.1])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay942pgy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 06:15:33 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CDWZq8eH85VQ6oiw/G2/UdT8K2gyyU4HQ9D9MCPUryvuCTKf8SKm9TP02Jz/q4QpD/DmjXpe8hEDGjut5U3k64gT9cGomZEtBDEWLjatU5rVN100k0sGK1GjvVdctrt9rPQjRuNdlJxV+USCwHk6pgb0jKBeUFbUaXC7lZq6Z6OGdHM310UnNFrhrRDwywBmViq/HS5UtfwLvJx+5+meV5evXZsvtA4RIW3H9bzIl8HmBl86pp4nMEL2sh0MguR8xGhQY+EC3MLjCH2av+oeQA1fcXMc9x6Irv2cqt++ik/7RTmgFD2NowVXzNkUZoowMVFUp6aDyuehN28F4sR4bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mpng8Bnr5U1GzeYCrsjaPPLvJwf0KnNk/T2Ngy8estk=;
 b=Ucho2vzjFZgj9cZK7UukvviTvltp5FXOFTTCyylNYaMgm5SdH4RluJy1ONb5ChrjuN81ccTSnG/125JolJvL3ShQ4PmGxksgGAx4S2UIK9O3m07MVYnz7SqJ4Wsi4wxWcstgqn92R24Y8AS8SMFU7+Tc5GG7idHzvDLLOB5+8DgxBxjXAHk+2FhVaDIKz/SjlEy+gQD4blvV5rQo8V27l8KoNclJADNCQjBGEfQzo9O1gPm3DvtQ/NPg6XmGUAqzlprZY59wDWTV4/nR7LYGHe+pqK3AmDW586o2IoVImPgilA5pWBbTSNUzR9E/kfsqeqLVdbWaPSP90gB0nyUoxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=suse.com smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mpng8Bnr5U1GzeYCrsjaPPLvJwf0KnNk/T2Ngy8estk=;
 b=U2LHhqMdLN8SwbVlBzXsLEyAjjsuTvC2erzKNrlxtQLj1s9qjE+4ZMxIA8yZ8pxIm5L+YFZARKsQHPF7Owj3gz6yPUZYgqGZ5dWMY3v8OmG/e7BoQkuxGypWYgdbCLyIVXDdCedmjwraRSc+no/nCer0BYN9EQ3a6WwzrtVfGRs=
Received: from CH0PR03CA0395.namprd03.prod.outlook.com (2603:10b6:610:11b::12)
 by CH3PR10MB7283.namprd10.prod.outlook.com (2603:10b6:610:12f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 12:15:25 +0000
Received: from DS2PEPF00007106.namprd05.prod.outlook.com
 (2603:10b6:610:11b:cafe::5f) by CH0PR03CA0395.outlook.office365.com
 (2603:10b6:610:11b::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 12:15:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DS2PEPF00007106.mail.protection.outlook.com (10.167.23.69) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 12:15:24 +0000
Received: from DFLE208.ent.ti.com (10.64.6.66) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 06:14:59 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 06:14:58 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 06:14:58 -0600
Received: from fllv0122.itg.ti.com (fllv0122.itg.ti.com [10.247.120.72])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3CEwSG2572849;
	Thu, 3 Dec 2026 06:14:58 -0600
Received: from localhost (meghana.dhcp.ti.com [172.24.231.93] (may be forged))
	by fllv0122.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6B3CEvTA011916;
	Thu, 3 Dec 2026 06:14:58 -0600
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
Subject: [PATCH net-next v2 2/2] net: ti: icssg-prueth: Add ethtool RX flow classification support
Date: Thu, 3 Dec 2026 17:44:32 +0530
Message-ID: <20261203121447.2605779-3-m-malladi@ti.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203121447.2605779-1-m-malladi@ti.com>
References: <20261203121447.2605779-1-m-malladi@ti.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007106:EE_|CH3PR10MB7283:EE_
X-MS-Office365-Filtering-Correlation-Id: ef9d33ad-5329-475c-7cc8-08df51371bcd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|36860700016|23010399003|1800799024|82310400026|921020|261021123027099003|261021135927099003|261021130227099003|261022105027099003|10067099003|56012099006|261022113327099003|261009223027099003|261102130727099003|261021121427099003|261022075727099003|261026121527099003|261026130827099003|261028144727099003|261026140227099003|261022115727099003|261102123227099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	onBmrmmWg52k0Ef1SAnjLRnxToEnul92afHkCl5xxVqZTAneFoxnU0kxUpzkoZRSsvtLiggu2D/WuZrvfaRGQFYESRpCzJ2zyfsyk1pPoBAX0JJ6MD5YmQIPW6P6bKvwKwnbV+VOQNv+WizrdTOl72Ei5Y2flgVjdvdc5czn4ktatzTl68/6e+iRwpeIMZtqolJvkVuckqjlwdEQiA3tQDbCjauRYXxViJxmTsH2etomaUOHsh4T6QaKWKcIBCaeY4w46oOgS263ssm7Rhl3xi3jeha1SX+X7JBjZbXoNzAKfMiC7crSVSd70uD3oEXa9kTO2GTlETzqGXzmSGwloytgj7RAEpIOKAJsOwuF0R4Fqr8BAWanLQOODw3Z5Q6KXBj0Y4dIr53P8QSTOX0xLf4LPm/oYVrDasvzs9CTs6ptqr/MYDA34QnG9sewfb7ZQG3JhJ+ghudigN5UVi4FUU45ais38omW3hvE7w7mxw8PuidV90gZiGs1Pf3dlUKPTr+oPpn/AXNZv9zguwMBZXD+kUbq+bVhcqOuR2vn+e3cMqxujLJ/dL+fg7PvSU3+qonkGJGU7G4PcUQXovurp/jISg3hJES98KPzwZw8Vg51P5iEjFXW/aNW0R5ln+8ukNj7WTw/2DqeCaE4dHRfwcoqdn74vAMmUY9w573xkLnaa0nehxQMaUFYmnDLYhgIkNdyDOPo30Iikvx9a7GbN2hBJwFnY9EHeGkzQhbJVjVBEQHPMrgBVlB9VQ885S+D
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(36860700016)(23010399003)(1800799024)(82310400026)(921020)(261021123027099003)(261021135927099003)(261021130227099003)(261022105027099003)(10067099003)(56012099006)(261022113327099003)(261009223027099003)(261102130727099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026130827099003)(261028144727099003)(261026140227099003)(261022115727099003)(261102123227099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FSgk2IrncprdAFEQZMIHZ2VxDKza8UL3t9MsEryBDeo/7Zd7Q9iSMu1Clvxg7AXQXHumRmCB5FONpUB3SVz92cb4Mc6tWM2vvmqIfkFUgjsP0M6Wa2d9FsP13mKR23uIiVaEsze+hgCfpAVlwvKJhHBhPRUD7NPfrgJnunCjkga64qg/euQlXa47VZ1NrVXhLfVAodNDsR6sGy8Fvnyx8RHIn1d1enVA0KbWYfHxucwoRpFCrFkLTSonDhbJYMrNGDbeHtYj3+OZP92afY2XLnNN9m/2jwrw9BPiebqEiaQ8Ke3KI+QOkrtuzdDWNIEUNfaGlrTiZBGMLUt7zd9ZNqm1upp0QBWw05LU9hcSqO1SmPWMC1NENhSRv63sZ/SK6nd/09bE6YNJtw+PRbMScweeIZVFVWS21ADuNJrJUxPSkpahoUaxUCTfH0qHO6oG
X-Exchange-RoutingPolicyChecked:
	DpuPcrEs4+LE60u2S6v2ruEy2FVgbem+IfmeaPLNsXo90vP1W3Ldmpt139O3EJvOR+csPLRK/y8yeBRln+wue5b+jQcibaok7cO+ViK9DHja2+7JeuNZf7q1ZQ0m1EN3apduSr2Gm8YFGXFLiDl2Gr0OanL9QRk2UA45JCMwLpKA/vz+p/Hiwjm+dvkn3LkWLpY3XjSBTtINts6AC9MTYTA1j5ZkiQoZEXaz1COXN9Tp1+Uczxgsg5PQeZ0DQsblQnd6DTKVXWQlyjiHzYyYuYWv59ZjdSErRuqJqF/pQh24nyP705le94zzS5E2Hq6vIRYhWMk2Z48N0QAZKdocKA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:15:24.0415
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ef9d33ad-5329-475c-7cc8-08df51371bcd
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007106.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7283
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX4sLT7ES7aAfI
 4cE/mPrssUd2DNeKP0/Eb1V6Pfjuxw3bcxYOlypQ/NFazAMZxO2GhEyJlXXxlagE1JzeW7JfKzd
 znygQ7C72GSpF1KpDmknKb6SVuDcIJU=
X-Proofpoint-ORIG-GUID: FRQUXGshJ9lczNtzZ3aQrAsz6LOXzl3z
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b115d65 cx=c_pps
 a=/vFeFcp+ixIfR90aQz5jMA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8 a=wX6SBqqFE2zhrH7H-GcA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXxcVmkO6jWiMS
 ze96RIIBBbnVrv2LxViWCRKub2X9wISsqjSvCvK/NV7TXtWcGWioLoVQiKQcE7ZA7WoZBdkP7wB
 r2mu/qlVrURArjFgodk2rbKZkrgXf9NIZSRLyYJhHqNKPw1lZuFivix0SSjphxDrEYRdTHS1Jza
 SDtNhtIkj9lWt6y3RBJMBKzOJKE3dYxJzXd2wJFLkGzmiGLB2o49mmpi4jfXoRfONZz7UsH0Qa3
 pRFUYKZ3ucFcUCR67iXTXhl2U9GL5CO/kP3JQyc9P5xZW85QhmjLFFl3vVWTKG1sVnpjdLV4VY8
 /kI6KHA8hgH9eNF7oALFdqoa5mEuH2oLMqM+YELi3lITiiwH2uGxDZopMbaPZI/NcCj5G6Jl2Dt
 3+Tz5YjvxBUqiAlXBDZ9TsaOIKou7RL9q8YFBrcfzpuOUop8a7e/4T1R9r8NcxQtnlD3QYbaMxL
 /C+B4EBhV72OKzviNHQ==
X-Proofpoint-GUID: FRQUXGshJ9lczNtzZ3aQrAsz6LOXzl3z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1015 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

Enable dynamic RX flow classification via ethtool set_rxnfc/get_rxnfc.
Users can install/remove filter rules to steer packets to specific RX flows
based on EtherType patterns via FT3 hardware filters.

- Add RXNFC rule tracking structures and lifecycle management
- Implement ethtool get_rxnfc/set_rxnfc callbacks
- FT3 slot allocation and hardware programming for pattern matching
- RX classifier OR table updates based on active rules
- Max 15 rules per EMAC, using FT3 slots 0-13,15 (slot 14 reserved)
- Reserve FT3 slot 9 when HSR offload is active: classifier 10's OR_EN
  (RX_CLASS_OR_DUP_PTP) has slot 9 set, so a user rule there would
  inadvertently trigger the HSR PTP duplicate classifier

Known limitation:
- ndev->stats.rx_errors/rx_dropped racy with concurrent NAPIs;
  per-cpu stats refactor deferred.

Signed-off-by: Meghana Malladi <m-malladi@ti.com>
---

Changelog for v2-v1:
  - prueth_emac_restart(): call icssg_rxnfc_rule_restore() for both ports;
    rules were lost after bridge/HSR mode change
  - icssg_rxnfc_classifier_update(): RMW for classifier 0 preserves BC|DA_P;
    add BC|DA_P to classifiers 1..N with active rules
  - icssg_rxnfc_rule_cleanup(): RMW for classifier 0 when clearing FT3 bits                                                                                              
  - icssg_rxnfc_rule_add(): change location bound to >= ICSSG_NUM_FT3_SLOTS (16);
    slot 15 now reachable explicitly
  - emac_get_rxnfc(): set info->data = ICSSG_NUM_FT3_SLOTS | RX_CLS_LOC_SPECIAL in
    both GRXCLSRLCNT and GRXCLSRLALL                                                      
  - allocate_ft3_slot(), icssg_rxnfc_rule_add(): reserve slot 9 in HSR offload mode;
    RX_CLASS_OR_DUP_PTP bit 9 in classifier 10's OR_EN causes user rules in slot 9 to   
    trigger the HSR PTP duplicate path                                                                                                                                     
  - icssg_ft3_program_filter(): declare ether_type as __be16; fixes sparse warning                                                                                       
  - Remove FT3_CFG_REGISTER_EQUAL and FT3_CFG_REGISTER_VLAN_SKIP;
    use FT3_VLAN_MODE_BOTH directly                                                                        
  - Document ndev->stats RMW race as known limitation, deferred

 .../net/ethernet/ti/icssg/icssg_classifier.c  | 440 +++++++++++++++++-
 drivers/net/ethernet/ti/icssg/icssg_ethtool.c |  60 +++
 drivers/net/ethernet/ti/icssg/icssg_prueth.c  |   7 +
 drivers/net/ethernet/ti/icssg/icssg_prueth.h  |   3 +-
 4 files changed, 508 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_classifier.c b/drivers/net/ethernet/ti/icssg/icssg_classifier.c
index 87a8577093dbb..cf664e93d5c3d 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_classifier.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_classifier.c
@@ -5,6 +5,7 @@
  *
  */
 
+#include <linux/cleanup.h>
 #include <linux/etherdevice.h>
 #include <linux/types.h>
 #include <linux/regmap.h>
@@ -13,7 +14,6 @@
 
 #define ICSSG_NUM_CLASSIFIERS	16
 #define ICSSG_NUM_FT1_SLOTS	8
-#define ICSSG_NUM_FT3_SLOTS	16
 
 #define ICSSG_NUM_CLASSIFIERS_IN_USE	5
 
@@ -105,6 +105,11 @@ enum ft1_cfg_type {
 	((BIT(slot) << RX_CLASS_FT_FT1_MATCH_SHIFT) & \
 	RX_CLASS_FT_FT1_MATCH_MASK)
 
+#define RX_CLASS_FT_FT3_MATCH(slot)	\
+	((BIT(slot) << RX_CLASS_FT_FT3_MATCH_SHIFT) & \
+	RX_CLASS_FT_FT3_MATCH_MASK)
+
+
 /* HSR/PRP protocol frame filtering */
 #define HSR_PTP_ETHERTYPE_OFFSET	0x12
 #define PRP_PTP_ETHERTYPE_OFFSET	0x0C
@@ -120,6 +125,12 @@ enum ft1_cfg_type {
 #define CLASSIFIER_PTP_DUP		10
 #define CLASSIFIER_HSR_TAG		11
 #define FT3_PTP_SLOT			14
+/* FT3 slot 9 is referenced by RX_CLASS_OR_DUP_PTP (bit 9) in classifier 10's
+ * OR_EN. HSR setup never programs the slot 9 FT3 filter, but if a user RXNFC
+ * rule occupies it, classifier 10 fires on that rule's EtherType. Reserve slot
+ * 9 when HSR offload mode is active.
+ */
+#define FT3_HSR_OR_SLOT			9
 
 /* RX class type */
 enum rx_class_sel_type {
@@ -532,3 +543,430 @@ void icssg_ft3_hsr_configurations(struct regmap *miig_rt, int slice,
 	}
 }
 EXPORT_SYMBOL_GPL(icssg_ft3_hsr_configurations);
+
+/* RX Flow Classification (ethtool) rule management */
+
+/* Allocate free FT3 slot, avoiding reserved slots */
+static int allocate_ft3_slot(struct prueth_emac *emac)
+{
+	u16 used = emac->rxnfc.ft3_slots_used | ICSSG_FT3_RESERVED_SLOTS;
+	int slot;
+
+	/* Slot 9 is implicitly used by the HSR PTP duplicate classifier's OR_EN.
+	 * Prevent user rules from triggering it accidentally.
+	 */
+	if (emac->prueth->is_hsr_offload_mode)
+		used |= BIT(FT3_HSR_OR_SLOT);
+
+	for (slot = 0; slot < ICSSG_NUM_FT3_SLOTS; slot++) {
+		if (!(used & BIT(slot))) {
+			emac->rxnfc.ft3_slots_used |= BIT(slot);
+			return slot;
+		}
+	}
+	return -ENOSPC;
+}
+
+/* Free allocated FT3 slot */
+static void free_ft3_slot(struct prueth_emac *emac, int slot)
+{
+	emac->rxnfc.ft3_slots_used &= ~BIT(slot);
+}
+
+/* Program FT3 filter slot with ethertype pattern */
+static void icssg_ft3_program_filter(struct regmap *miig_rt, int slice,
+				     int slot, struct icssg_rxnfc_rule *rule)
+{
+	const struct ethtool_rx_flow_spec *fs = &rule->flow_spec;
+	__be16 ether_type;
+
+	/* Extract EtherType from flow spec (network byte order) */
+	ether_type = fs->h_u.ether_spec.h_proto;
+
+	/* Deactivate filter before programming */
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_CFG), 0);
+
+	/* EtherType is at byte 12 in standard Ethernet frames */
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_START),
+		     PRP_PTP_ETHERTYPE_OFFSET);
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_START_AUTO), 0);
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_START_OFFSET), 0);
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_JUMP_OFFSET), 0);
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_LEN), 0);
+
+	/* FT3 compares a 32-bit LE word at FT3_START. EtherType occupies the
+	 * lower 16 bits of that word. FT3_T_MASK=0xFFFF0000 masks the upper
+	 * 16 bits (payload bytes), so only the lower 16 bits are compared.
+	 *
+	 * h_proto is __be16 (network byte order). On LE the raw integer value
+	 * equals the lower 16 bits of the LE 32-bit word at the EtherType
+	 * offset in the frame — e.g. IPv4 0x0800 BE → h_proto = 0x0008 on LE,
+	 * which is exactly what FT3 sees in the lower 16 bits of the word at
+	 * byte 12. No conversion needed; using be16_to_cpu() here would invert
+	 * the byte order and break the match.
+	 * Reference: FT3_PTP_PATTERN = 0xF788 = htons(0x88F7) = raw h_proto value.
+	 */
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_T),
+		     (__force u32)ether_type);
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_T_MASK), FT3_ETHERTYPE_MASK);
+
+	/* Enable filter: register-equal mode (same value as FT3_VLAN_MODE_BOTH) */
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_CFG),
+		     FT3_VLAN_MODE_BOTH);
+}
+
+/* Disable FT3 filter slot */
+static void icssg_ft3_disable_filter(struct regmap *miig_rt, int slice, int slot)
+{
+	regmap_write(miig_rt, FT3_N_REG(slice, slot, FT3_CFG), 0);
+}
+
+/* Update RX classifiers for all active FT3 rules.
+ * Classifier N maps to RX flow N (firmware routes classifier-N hits to
+ * UDMA flow rx_flow_id_base + N). Build a per-classifier OR table so
+ * that each target queue gets its own classifier entry.
+ */
+static void icssg_rxnfc_classifier_update(struct prueth_emac *emac)
+{
+	struct prueth *prueth = emac->prueth;
+	struct regmap *miig_rt = prueth->miig_rt;
+	int slice = prueth_emac_slice(emac);
+	u32 or_table[ICSSG_NUM_CLASSIFIERS] = { };
+	struct icssg_rxnfc_rule *rule;
+	int n;
+
+	if (slice < 0)
+		return;
+
+	/* Build per-classifier OR table: classifier index = target queue index */
+	list_for_each_entry(rule, &emac->rxnfc.rules, list) {
+		int cls = rule->queue_index;
+
+		if (cls < emac->rx_flow_num)
+			or_table[cls] |= RX_CLASS_FT_FT3_MATCH(rule->ft3_slot);
+	}
+
+	/* Update OR tables for classifiers 0..rx_flow_num-1 using RMW so that
+	 * non-FT3 bits (e.g. RX_CLASS_FT_BC | RX_CLASS_FT_DA_P set by
+	 * icssg_class_default()) are preserved. Only the FT3-match field
+	 * (RX_CLASS_FT_FT3_MATCH_MASK) is replaced.
+	 *
+	 * Classifiers 1..N start with OR_EN=0 after icssg_class_default()
+	 * (non-SR1 sets num_classifiers=1, leaving them zeroed). Add BC|DA_P
+	 * when they carry FT3 rules so that only host-addressed frames are
+	 * steered — without it the classifier is a promiscuous EtherType match.
+	 *
+	 * Use RX_CLASS_N_REG (rx_class_base), NOT RX_CLASS_OR_REG
+	 * (rx_class_or_base = rx_class_base + 4): the latter lands on AND_EN
+	 * of classifier n+1 instead of OR_EN of classifier n.
+	 */
+	for (n = 0; n < emac->rx_flow_num; n++) {
+		u32 val;
+
+		if (n == 0) {
+			/* Classifier 0: RMW to preserve default BC|DA_P bits
+			 * set by icssg_class_default().
+			 */
+			regmap_read(miig_rt,
+				    RX_CLASS_N_REG(slice, n, RX_CLASS_OR_EN), &val);
+			val &= ~RX_CLASS_FT_FT3_MATCH_MASK;
+			val |= or_table[n];
+		} else if (or_table[n]) {
+			/* Classifiers 1..N with active rules: add BC|DA_P so
+			 * only host-addressed frames are steered.
+			 */
+			val = RX_CLASS_FT_BC | RX_CLASS_FT_DA_P | or_table[n];
+		} else {
+			/* Classifiers 1..N with no rules: clear entirely.
+			 * Must not leave BC|DA_P here — it would steal all
+			 * host traffic away from classifier 0.
+			 */
+			val = 0;
+		}
+		regmap_write(miig_rt, RX_CLASS_N_REG(slice, n, RX_CLASS_OR_EN), val);
+	}
+}
+
+/* Validate rule parameters */
+static int validate_rule(struct prueth_emac *emac,
+			 struct ethtool_rx_flow_spec *fs)
+{
+	/* Only ETHER_FLOW supported; reject extension flags */
+	if (fs->flow_type != ETHER_FLOW)
+		return -EOPNOTSUPP;
+
+	/* Only exact EtherType match supported — reject partial proto mask,
+	 * non-zero MAC address masks, and flow extension flags.
+	 */
+	if (fs->m_u.ether_spec.h_proto != htons(0xFFFF))
+		return -EOPNOTSUPP;
+	if (!is_zero_ether_addr(fs->m_u.ether_spec.h_dest) ||
+	    !is_zero_ether_addr(fs->m_u.ether_spec.h_source))
+		return -EOPNOTSUPP;
+
+	/* Check RX queue is valid */
+	if (fs->ring_cookie >= emac->rx_flow_num)
+		return -EINVAL;
+
+	return 0;
+}
+
+/* Check if identical rule already exists */
+static bool rule_exists(struct prueth_emac *emac,
+			struct ethtool_rx_flow_spec *fs)
+{
+	struct icssg_rxnfc_rule *rule;
+
+	list_for_each_entry(rule, &emac->rxnfc.rules, list) {
+		if (rule->flow_spec.flow_type == fs->flow_type &&
+		    rule->flow_spec.h_u.ether_spec.h_proto ==
+		    fs->h_u.ether_spec.h_proto) {
+			return true;
+		}
+	}
+	return false;
+}
+
+/* Initialize RX flow classification */
+void icssg_rxnfc_rule_init(struct prueth_emac *emac)
+{
+	INIT_LIST_HEAD(&emac->rxnfc.rules);
+	mutex_init(&emac->rxnfc.rxnfc_lock);
+	emac->rxnfc.rxnfc_rule_count = 0;
+	emac->rxnfc.ft3_slots_used = ICSSG_FT3_RESERVED_SLOTS; /* Mark slot 14 reserved */
+}
+EXPORT_SYMBOL_GPL(icssg_rxnfc_rule_init);
+
+/* Restore RX flow classification hardware state from the in-memory rule list.
+ * Call after icssg_class_default() resets the classifier registers on open or
+ * after firmware restart so that existing rules take effect again.
+ */
+void icssg_rxnfc_rule_restore(struct prueth_emac *emac)
+{
+	struct prueth *prueth = emac->prueth;
+	struct regmap *miig_rt = prueth->miig_rt;
+	int slice = prueth_emac_slice(emac);
+	struct icssg_rxnfc_rule *rule;
+
+	if (slice < 0)
+		return;
+
+	guard(mutex)(&emac->rxnfc.rxnfc_lock);
+
+	list_for_each_entry(rule, &emac->rxnfc.rules, list)
+		icssg_ft3_program_filter(miig_rt, slice, rule->ft3_slot, rule);
+
+	icssg_rxnfc_classifier_update(emac);
+}
+EXPORT_SYMBOL_GPL(icssg_rxnfc_rule_restore);
+
+/* Cleanup RX flow classification */
+void icssg_rxnfc_rule_cleanup(struct prueth_emac *emac)
+{
+	struct prueth *prueth = emac->prueth;
+	struct regmap *miig_rt = prueth->miig_rt;
+	int slice = prueth_emac_slice(emac);
+	struct icssg_rxnfc_rule *rule, *tmp;
+	int n;
+
+	if (slice < 0)
+		return;
+
+	guard(mutex)(&emac->rxnfc.rxnfc_lock);
+
+	/* Disable all active FT3 filters */
+	list_for_each_entry_safe(rule, tmp, &emac->rxnfc.rules, list) {
+		icssg_ft3_disable_filter(miig_rt, slice, rule->ft3_slot);
+		free_ft3_slot(emac, rule->ft3_slot);
+		list_del(&rule->list);
+		kfree(rule);
+	}
+
+	emac->rxnfc.rxnfc_rule_count = 0;
+	emac->rxnfc.ft3_slots_used = ICSSG_FT3_RESERVED_SLOTS;
+
+	/* Clear FT3 bits from classifiers 0..rx_flow_num-1. Use RMW for
+	 * classifier 0 to preserve its BC|DA_P default-accept bits; for
+	 * classifiers 1..N (which had BC|DA_P added by classifier_update)
+	 * clear everything since no rules remain to steer traffic there.
+	 */
+	for (n = 0; n < emac->rx_flow_num; n++) {
+		u32 val;
+
+		if (n == 0) {
+			regmap_read(miig_rt,
+				    RX_CLASS_N_REG(slice, n, RX_CLASS_OR_EN), &val);
+			val &= ~RX_CLASS_FT_FT3_MATCH_MASK;
+		} else {
+			val = 0;
+		}
+		regmap_write(miig_rt, RX_CLASS_N_REG(slice, n, RX_CLASS_OR_EN), val);
+	}
+}
+EXPORT_SYMBOL_GPL(icssg_rxnfc_rule_cleanup);
+
+/* Add a new RX flow classification rule */
+int icssg_rxnfc_rule_add(struct prueth_emac *emac, struct ethtool_rxnfc *info)
+{
+	struct ethtool_rx_flow_spec *fs = &info->fs;
+	struct prueth *prueth = emac->prueth;
+	struct regmap *miig_rt = prueth->miig_rt;
+	int slice = prueth_emac_slice(emac);
+	struct icssg_rxnfc_rule *rule;
+	int ft3_slot;
+	int ret;
+
+	if (slice < 0)
+		return -EINVAL;
+
+	/* Validate rule parameters */
+	ret = validate_rule(emac, fs);
+	if (ret)
+		return ret;
+
+	/* Validate explicit location: reject special specifiers, out-of-range
+	 * values, and the reserved slot 14 used by HSR/PRP.
+	 * Bound against ICSSG_NUM_FT3_SLOTS (16), not ICSSG_RXNFC_MAX_RULES
+	 * (15), so that slot 15 is reachable as an explicit location.
+	 */
+	if (fs->location != RX_CLS_LOC_ANY) {
+		if (fs->location >= ICSSG_NUM_FT3_SLOTS ||
+		    BIT(fs->location) & ICSSG_FT3_RESERVED_SLOTS ||
+		    (emac->prueth->is_hsr_offload_mode &&
+		     fs->location == FT3_HSR_OR_SLOT))
+			return -EINVAL;
+	}
+
+	guard(mutex)(&emac->rxnfc.rxnfc_lock);
+
+	/* Check max rules */
+	if (emac->rxnfc.rxnfc_rule_count >= ICSSG_RXNFC_MAX_RULES)
+		return -ENOSPC;
+
+	/* Check for duplicate flow spec */
+	if (rule_exists(emac, fs))
+		return -EEXIST;
+
+	/* Allocate FT3 slot. For explicit locations, the location IS the FT3
+	 * slot — this keeps location and slot aligned so rule_del operates on
+	 * the correct hardware slot. For RX_CLS_LOC_ANY, auto-allocate the
+	 * lowest free slot and assign it as the location.
+	 */
+	if (fs->location != RX_CLS_LOC_ANY) {
+		ft3_slot = fs->location;
+		if (emac->rxnfc.ft3_slots_used & BIT(ft3_slot))
+			return -EBUSY;
+		emac->rxnfc.ft3_slots_used |= BIT(ft3_slot);
+	} else {
+		ft3_slot = allocate_ft3_slot(emac);
+		if (ft3_slot < 0)
+			return -ENOSPC;
+		fs->location = ft3_slot;
+	}
+
+	/* Allocate rule structure */
+	rule = kzalloc(sizeof(*rule), GFP_KERNEL);
+	if (!rule) {
+		free_ft3_slot(emac, ft3_slot);
+		return -ENOMEM;
+	}
+
+	/* Program FT3 hardware */
+	rule->flow_spec = *fs;
+	rule->ft3_slot = ft3_slot;
+	rule->queue_index = fs->ring_cookie;
+	rule->location = fs->location;
+
+	icssg_ft3_program_filter(miig_rt, slice, ft3_slot, rule);
+
+	/* Add to rule list */
+	list_add(&rule->list, &emac->rxnfc.rules);
+	emac->rxnfc.rxnfc_rule_count++;
+
+	/* Update classifier */
+	icssg_rxnfc_classifier_update(emac);
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(icssg_rxnfc_rule_add);
+
+/* Delete a RX flow classification rule */
+int icssg_rxnfc_rule_del(struct prueth_emac *emac, u32 location)
+{
+	struct prueth *prueth = emac->prueth;
+	struct regmap *miig_rt = prueth->miig_rt;
+	int slice = prueth_emac_slice(emac);
+	struct icssg_rxnfc_rule *rule, *tmp;
+	int ret = -ENOENT;
+
+	if (slice < 0)
+		return -EINVAL;
+
+	guard(mutex)(&emac->rxnfc.rxnfc_lock);
+
+	list_for_each_entry_safe(rule, tmp, &emac->rxnfc.rules, list) {
+		if (rule->location == location) {
+			icssg_ft3_disable_filter(miig_rt, slice, rule->ft3_slot);
+			free_ft3_slot(emac, rule->ft3_slot);
+			list_del(&rule->list);
+			kfree(rule);
+			emac->rxnfc.rxnfc_rule_count--;
+			icssg_rxnfc_classifier_update(emac);
+			ret = 0;
+			break;
+		}
+	}
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(icssg_rxnfc_rule_del);
+
+/* Get single RX flow classification rule */
+int icssg_rxnfc_rule_get(struct prueth_emac *emac, u32 location,
+			 struct ethtool_rx_flow_spec *fs)
+{
+	struct icssg_rxnfc_rule *rule;
+	int ret = -ENOENT;
+
+	guard(mutex)(&emac->rxnfc.rxnfc_lock);
+
+	list_for_each_entry(rule, &emac->rxnfc.rules, list) {
+		if (rule->location == location) {
+			*fs = rule->flow_spec;
+			ret = 0;
+			break;
+		}
+	}
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(icssg_rxnfc_rule_get);
+
+/* Get all RX flow classification rules */
+int icssg_rxnfc_rule_get_all(struct prueth_emac *emac, u32 *rule_locs,
+			     u32 rule_locs_capacity, u32 *rule_cnt)
+{
+	struct icssg_rxnfc_rule *rule;
+	u32 count = 0;
+	int ret = 0;
+
+	guard(mutex)(&emac->rxnfc.rxnfc_lock);
+
+	list_for_each_entry(rule, &emac->rxnfc.rules, list) {
+		if (!rule_locs) {
+			/* Caller passed rule_cnt=0: just count active rules */
+			count++;
+			continue;
+		}
+		if (count >= rule_locs_capacity) {
+			ret = -EMSGSIZE;
+			break;
+		}
+		rule_locs[count++] = rule->location;
+	}
+
+	*rule_cnt = count;
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(icssg_rxnfc_rule_get_all);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_ethtool.c b/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
index 8af4bba62efa7..b74e1a9706e40 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
@@ -302,6 +302,63 @@ static int emac_set_per_queue_coalesce(struct net_device *ndev, u32 queue,
 	return 0;
 }
 
+static u32 emac_get_rx_ring_count(struct net_device *ndev)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+
+	return emac->rx_flow_num;
+}
+
+static int emac_get_rxnfc(struct net_device *ndev, struct ethtool_rxnfc *info,
+			  u32 *rule_locs)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+	int ret = 0;
+
+	if (emac->is_sr1)
+		return -EOPNOTSUPP;
+
+	switch (info->cmd) {
+	case ETHTOOL_GRXCLSRLCNT:
+		info->rule_cnt = emac->rxnfc.rxnfc_rule_count;
+		info->data = ICSSG_NUM_FT3_SLOTS | RX_CLS_LOC_SPECIAL;
+		break;
+	case ETHTOOL_GRXCLSRULE:
+		ret = icssg_rxnfc_rule_get(emac, info->fs.location, &info->fs);
+		break;
+	case ETHTOOL_GRXCLSRLALL: {
+		u32 rule_cnt = 0;
+
+		info->data = ICSSG_NUM_FT3_SLOTS | RX_CLS_LOC_SPECIAL;
+		ret = icssg_rxnfc_rule_get_all(emac, rule_locs,
+					       info->rule_cnt, &rule_cnt);
+		info->rule_cnt = rule_cnt;
+		break;
+	}
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	return ret;
+}
+
+static int emac_set_rxnfc(struct net_device *ndev, struct ethtool_rxnfc *info)
+{
+	struct prueth_emac *emac = netdev_priv(ndev);
+
+	if (emac->is_sr1)
+		return -EOPNOTSUPP;
+
+	switch (info->cmd) {
+	case ETHTOOL_SRXCLSRLINS:
+		return icssg_rxnfc_rule_add(emac, info);
+	case ETHTOOL_SRXCLSRLDEL:
+		return icssg_rxnfc_rule_del(emac, info->fs.location);
+	default:
+		return -EOPNOTSUPP;
+	}
+}
+
 const struct ethtool_ops icssg_ethtool_ops = {
 	.get_drvinfo = emac_get_drvinfo,
 	.get_msglevel = emac_get_msglevel,
@@ -325,5 +382,8 @@ const struct ethtool_ops icssg_ethtool_ops = {
 	.set_eee = emac_set_eee,
 	.nway_reset = emac_nway_reset,
 	.get_rmon_stats = emac_get_rmon_stats,
+	.get_rx_ring_count = emac_get_rx_ring_count,
+	.get_rxnfc = emac_get_rxnfc,
+	.set_rxnfc = emac_set_rxnfc,
 };
 EXPORT_SYMBOL_GPL(icssg_ethtool_ops);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
index bda6d92a8158d..ecd42abe9a3f9 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
@@ -1932,6 +1932,13 @@ static int prueth_emac_restart(struct prueth *prueth)
 		return ret;
 	}
 
+	/* Restore RXNFC rules: prueth_emac_common_start() calls
+	 * icssg_class_default() which resets all classifier OR_EN registers,
+	 * wiping any active FT3 steering rules.
+	 */
+	icssg_rxnfc_rule_restore(emac0);
+	icssg_rxnfc_rule_restore(emac1);
+
 	/* Enable forwarding for both PRUeth ports */
 	ret = icssg_set_port_state(emac0, ICSSG_EMAC_PORT_FORWARD);
 	ret |= icssg_set_port_state(emac1, ICSSG_EMAC_PORT_FORWARD);
diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.h b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
index 9feb1866d34c9..555b1774e03c6 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_prueth.h
+++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.h
@@ -194,7 +194,8 @@ struct prueth_swdata {
 #define ICSSG_MIN_COALESCE_USECS 20
 
 /* RX flow classification (ethtool) */
-#define ICSSG_RXNFC_MAX_RULES    15      /* Max user-installable rules */
+#define ICSSG_NUM_FT3_SLOTS      16      /* Total FT3 filter slots */
+#define ICSSG_RXNFC_MAX_RULES    15      /* Max user-installable rules (slot 14 reserved) */
 #define ICSSG_FT3_RESERVED_SLOTS BIT(14) /* Slot 14 reserved for HSR/PRP */
 
 /* RX flow classification rule structure */
-- 
2.43.0

