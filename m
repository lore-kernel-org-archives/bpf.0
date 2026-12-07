Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796686099;
	b=s6jXCg4++0yf4ZKDckQGQkW219O6QuoBLlkwT3WHbtWUWNrpr3+IjWcd7VvddvTWgKyf
	 kjwMXM0Z1DV+KL0DM9d9m2/PFJUdRg9hTYLaCChSXqtKdWiu1Sh4u1toK8eaydsinM+7f
	 v3D5StAj7acy/FxOHZQt7oRikBd6MKYCGNB0/rmKvvT6B7h5kp76HEx8YRKgdqpPFUDxa
	 BQ5cTGkihlfDt6Ywf3SRetd/6RR+OcIdgO4JP+C2oeC0IyIoUYufn5zL7YfjukK98TGyo
	 Voja4YLQysQVr2n9ZACTa75tA6xDJ5VoIMe7SM2TsPJNMsGUgGpjnnIGF7ql173ap+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686099;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=0CfFecgsaTST59WxSR9bGnD8BEI1GCQ0RM2zCGUBCHU=;
	b=IU6cjrQgB18icNLTJNIAn3jFrIJEsubBDfiCn8U9eV+UX3vd6n3UhN1s6lGgGS2USrUQ
	 ubG2lOv6ATiNNPlTY4AH2/Jc+7LerciGy+C3jxdhS8OIGaIbhaa/gq22HbxXz/4+ENs2i
	 kfpxSd0KtvNXmc3y15VslpHwb7n8O0VMIqsdr/bXpAc674v7EOCnh5voNkegHBtQBMjkF
	 eotlV8YRfuYM2/jL13iezP6nLne9lfcbfAknvqRmSfpqE8n0rUmmo/0IGp5ybxhlEgqfx
	 5FEV3bapC+ZruetnU+gP03xBRUyKHMmzsK9Ezm/UbmDqOwFep+pFL7+EFdm24YKK2CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDYGKTuF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9AA606A31D;
	Mon,  7 Dec 2026 23:28:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB9AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDYGKTuF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796686099; x=1828222099;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=0CfFecgsaTST59WxSR9bGnD8BEI1GCQ0RM2zCGUBCHU=;
  b=gDYGKTuFKu42uDdyyopkeN7O1WhLcvs5mL71gY/MoK7h1P9teqypMASL
   9fMma6a/8bZ2YH8zqxt66qqCmcz+bYwiEdIHh9OCWR1vWyjpJXSGu2Jkp
   bPF6ezEt9goxCMJetvrI2p34nbTNS7GzH83CbHNbGhNeo0b2AaaiQyPZz
   D/5swXbngVKAjUT+K6fK4/it+sUtnnbWN/quOISfI+ZM0omUxSojyekh4
   WYUQUjmwWB+y1ab6gTDpirsWuntzuRy5SCRh5OJZDHxUHSFQFn1QcKSv+
   Z9jcH3E8cvhdjeQVjTnSWhGB9jlC2X2/+ApOg2VR2n5wFJ8cBYrODQqAm
   g==;
X-CSE-ConnectionGUID: R+qJYEU0TReGobjLvI/Pag==
X-CSE-MsgGUID: qD0fffB2Q6asmKEuySUm8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692721"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5692721"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:28:18 -0800
X-CSE-ConnectionGUID: /ppbJrSRTreFnbVN2L7mCg==
X-CSE-MsgGUID: lmi+mFJvQTiNDzalKhjhkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14701922"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:28:17 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:28:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 15:28:16 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.2) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 15:28:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JCHQEQZeRr0KDTs5eV7raltufmpfrSjN34pa9uCipq80v6ddQrWGDMF4X7+/pyiBbI2WkBv0Zd03EhIjMcXR3zCkWvYL8RSpi/xYl2d/omEBrlunQFXrXBAlo2xtBe1Ih+ZGjuFvhoU+InPnAFBSkCfNcD5ez2aB52qF5B7ot/KcyidSApnpHTMCdHPvzOBgt8Ww0kPFWKyEdmRfvjSjGswWeITHav0LWMYm8NMM9NQlS39G8rzHtoNtk0GQTmN7icTeRkWGyJ8oAVTVWuIuwE8zCS+9GaYQyQuWdMa0eS54c5ybFIfAdbqyW9S/tYu9JeEy28FY865pWYGaD8P2uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0CfFecgsaTST59WxSR9bGnD8BEI1GCQ0RM2zCGUBCHU=;
 b=grOopStGLQUT57Gt9n6iUk/3eGAIuThAzwhgcd+R22DSp6CidkSxTzVYqfGSyOb+z3pnP71z6RFWeqUCOWvgEApj37hcenX8m/JfjJt3wuMIfeY0A7YPIV80X6D/R7/2jEUi8fsO+MuWVTgu8F4gooJ1d3eqbA5YBU5EF3n2KUQeJAtdKBrsaGxZzpjNHgm1FWl0RkOCVn+qafWQhpGNjY7t0KBJW3g/yc5AiadoG79pEkNxNtUiMl9+Qma5jVafrR1v0UvBjEM1NDCgX0gSFuWoY1V+XQEVIHBXmimGI2aJ+Blsl/fkYXiKIrzbOIjeO6PhIRV4MTE/GUPqCDK3Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SN7PR11MB7707.namprd11.prod.outlook.com (2603:10b6:806:322::17)
 by SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 23:28:13 +0000
Received: from SN7PR11MB7707.namprd11.prod.outlook.com
 ([fe80::4f8d:df4d:ca31:37f2]) by SN7PR11MB7707.namprd11.prod.outlook.com
 ([fe80::4f8d:df4d:ca31:37f2%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:28:13 +0000
Message-ID: <d932b89f-9370-4a04-a9ca-95440a6baad6@intel.com>
Date: Mon, 7 Dec 2026 15:28:09 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] igb: leave room for the Rx timestamp header in 2 KiB
 build_skb buffers
To: <willemb@google.com>, Tjerk Kusters via B4 Relay
	<devnull+tkusters.aweta.nl@kernel.org>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
	"Jesper Dangaard Brouer" <hawk@kernel.org>, John Fastabend
	<john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, Sven
 Auhagen <sven.auhagen@voleatech.de>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<bpf@vger.kernel.org>, <stable@vger.kernel.org>, Tjerk Kusters
	<tkusters@aweta.nl>
References: <20261127-igb-skb-pad-v1-1-7e069eaf16d7@aweta.nl>
 <willemb.100da25edad7b@google.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <willemb.100da25edad7b@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR03CA0008.namprd03.prod.outlook.com
 (2603:10b6:303:8f::13) To SN7PR11MB7707.namprd11.prod.outlook.com
 (2603:10b6:806:322::17)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR11MB7707:EE_|SJ2PR11MB7546:EE_
X-MS-Office365-Filtering-Correlation-Id: df31c2bc-fe1d-4eea-247d-08df54b9c2f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|7416014|23010399003|376014|22082099003|18002099003|921020|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261022113327099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|4143699003|5023799004|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: 3MfilhCwWe+P6cF0mFBX1t90Aa8Tz6eztewYobWfQ+9Ukj0/gSrHkZpmc3Zz4JYrI/4NMjd+DBI2XGrbpXIQGn20fXUce3jParGE1EfJgXfuwwuiIoUpfeh7pdb6b2Rw1YsOqm8zwQqUil2qPAbxz1GR0IawJIhSaKe/kvK2NTVN6V5LOpPPGeRW7ROy/Y/FJQjMv9jH9JGhgLLeXmY8DUZviWpuvrCKsVugSrKfx3Xp7GEsD46KA5yEtWTD2enBNogzy6vnt7r3IEndCW+4jv51CiwMXTFRkDJwJM+ft7EHW6lGEZmgZRrOgLtdMpmwhYSpE5yY2FpyeXybosBWyLDtG9qsQDrVXSKbP5j/8Y9nM9rENkqJz8EQ8dzIK8q5kDnFMlnjmmxKSLrN608I8hm1INyuMFrZoeKch/mEY8ae/VZ+VDAkDruSQsHcI/eYablQ/FMv4gJldroUJHPDG+Vs/dWHrvnb6KxFEua85ngvYmUDoafig2tPchH4KtqQe6W8/cKSEtm/Y4qSbbfgJ/ocAhUUZoLROWhjPNfc8ZRKmPgiDa8ko0svSvvtEyeIbFwfczeekVZ1xfBIl/2yGpwmeXE2p/qjQ2C3Ue+9SAxzhUwNlBrtGtahFX7a+mgjCoXRA15DJxgLtTKS+rp9ng==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR11MB7707.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(23010399003)(376014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RXRqYzZCZjBNRlhiT2g1ZHZ2VWdKOG4zUjFGK3MwVU9HelQxc0s0d01hSDhI?=
 =?utf-8?B?Z21CVXEyNlBSOXRhaEJtMmNpbWtIQUF0cElXT1pkdUdtMzBnNllSOGV1em5P?=
 =?utf-8?B?bFo2U3JobTBJZTN3UVBKVS9iV1dnUStMV0VFTDYyYTlHR21yZ0paU3BHMWx1?=
 =?utf-8?B?USs2WFNLOXZhSlY2T29paUJHb2tqenlNYjBkWm5Pd2NuRlhPOGg3OUVQZElm?=
 =?utf-8?B?NmI4V0gxb2VnSXZKZkVQU3BpMzV3eEdqaXc3aDFWSENvVHExRDlNZzhEbWM4?=
 =?utf-8?B?Qk9haUlFOVc4Yk1sS3hQSHU0aDcvNk5FVzZkcG5RVXFjb2ZFQzNvcStCTnhE?=
 =?utf-8?B?T3J6dXZaT0dORFQrZHZjenhOc2JoeVZEaEx5ZTRiNE9CR2FsKytqVy9xWWln?=
 =?utf-8?B?WWRQWU00UUFuNDRrcjhCb3ZiMTBCVDJtV2NUcksyM0s1MTFGK2lzcXp4SDU3?=
 =?utf-8?B?VnJ2cDF6UHZkSll6blYwdWxEWGN1SS96dG5vNUdwdmJwN29qZVd0Y29wcTQ4?=
 =?utf-8?B?REtldmFKa0k4ODgwVGFBUTN3WHg0Vk55dk44ZVAxRzZjYUtML2lmRnVyVGww?=
 =?utf-8?B?eFg1V0VicysxY3MyUFlwdzlKL014NGZoU21VTWdHWWJiU0JoejJOeWxHY3p1?=
 =?utf-8?B?N09BdlVaQmVMRG0xN3REdGpTZEtLdXpzcmFNOVp4UlBtNngzWnFlcGY5MEtX?=
 =?utf-8?B?djdLM01lbnNCZTVtb2s4SnQ2K3Z1NnNWbFJKaHUrWEN4RmNJNWh5bTlIQWVB?=
 =?utf-8?B?UFp3QSs0U28zSENKRVN4bERaZ0dpcVNDb3MzU0lhVWh4N0ZkMUVQeGhXOWxl?=
 =?utf-8?B?eWJpdzVBRDlKL1VQSWxzdkhqTldkOUVRc0NITEo1R2RhelpGLzFMWFZKR1BQ?=
 =?utf-8?B?UjVicnFPaTZTenNzL3lYNGdGcWsvc0g0TkkvNGQ3Z0RZOGtFeGJXcjAyUjRr?=
 =?utf-8?B?Q3p3SElsa1EvR3hZUHNlMElnV0Frb3dqeU5ST1pkYlhTS0VIa1ozdGdqVHor?=
 =?utf-8?B?TTcvbEtoakUxQ1RWb00vYXRxVWNlSnd6YzAvU2RYTm1mbW01ZGhDaVBjNU8v?=
 =?utf-8?B?UUlPOER1eG1ZdWE3KzZSamkxSmVJRGJRZzIxSWdtZzhiWUplWkpJWGhGU1c5?=
 =?utf-8?B?cUc0V0ZmakZ3aGxwdzFqMWdIZHV6YURyUTBrVllwRVNqQitMaVN6NzhVdzRi?=
 =?utf-8?B?cGEzRmNaemhoVmZoa3RqR1Q0eW83N3NDNUU3MnQyTVgyYWRtdkdwTk0rTHE4?=
 =?utf-8?B?eVpMdHA0OElXdzZaRGNYakVxL0tCZjAzT0VVcW1NY0hHMnRTNUNwM3c3bE9u?=
 =?utf-8?B?cnJnSVNHRUJZT1JGRVk3Snp5NFViVjZmSGFaYzNhaVBVUzFrMlVnQUxUdHhJ?=
 =?utf-8?B?bnNJQUxrSjZ6SXF4LzRIb2ZoZFUzTlpYbC9uTmNWTm5OSHZtRmhPZzZPYkxl?=
 =?utf-8?B?bGJOU2JqaGl4dEh0UU1WWis5Z3EzSm1iaTZJMEZYbG5yNFpucmpKb2hhUmp5?=
 =?utf-8?B?N1pRaWg2Vy9RZkxpbkUyeGdPTUdyTlJHbkRST0tHY053YTFjVGFqOXhIMGhz?=
 =?utf-8?B?YXFEMEp0Sm5kbGdLZ0xtMHlVK0dxMWtZdS92cVNrNDloOTY0b3AvT2MyQ3hK?=
 =?utf-8?B?a0lqd3ZxYmRIdDJqbmpEMWNWY29jdkV0YXhxR01DZlRiTUhmQXE4TW1hL0Fs?=
 =?utf-8?B?bThpVC82SzI3UXVnbUhWazRVallJVWNSaVNJNEJFazZOZWtPMmZlU3dCVjdw?=
 =?utf-8?B?Qk41bHJ4L0JpajFTT3VuSmt1R3ptRjFhS3FNMUxDU0VxaElRZjZhcnRVbURo?=
 =?utf-8?B?YitIY3Y4aCtLZERuVER3djc2UmY4V3VvdkROeElxUkVSdnpSTjliRkc3cksw?=
 =?utf-8?B?MjMyUjdNZXRJczJibnhsNXlWLzVlbTZ1ZW5tcCtuZk9YRGJldXNjRzVnU2hN?=
 =?utf-8?B?SEdHNzZJaGtZWlh0N2NLUWluWUFiVm1DR1drMmdTcVZPVG5wczREcmtPZlBE?=
 =?utf-8?B?UmZLTFRFckJJdFlOb3VYaHN3bmdHaW40M3dXNDBDeUdXVUpmdEtzaXlHR3Bv?=
 =?utf-8?B?Mkt2Tzl6NzcvUHRsdldsbUhEUTNsWk5tZHBPUkJaM0hIRWtKSStWR1cwbkUv?=
 =?utf-8?B?TU1vUG1zdEZXK2M2WXJYYkRrT1hvOGxENlROR1paYmxDYllwc2theHBxYTBX?=
 =?utf-8?B?MTBBV0cxSGtzM2hKQ2I0S1MrdCtmalVuQ3B3cWVGSEU1SGpqSlF6cEFMczlG?=
 =?utf-8?B?RWU1azBhcE9jMDBBaVpuTDY3UkZLS0Q3YzJHaTN1TURqNkYxZmFKNy9SbklK?=
 =?utf-8?B?cEsvYzBTUHdVZzlaVURnaGdQNWRlWVh5dW5rcjRodVV4bWg5Y09qMGQ1SlN4?=
 =?utf-8?Q?p5fZU0jRggKz4n0c=3D?=
X-Exchange-RoutingPolicyChecked: Sz7F9RJghm45oRkRL6+VT3zEESttgsX0RvZOjcToDB9rc9id1YKvXyMQ0DET5v6MUB6P3opaZmc4FalRsz8qh3cGr8weI7ud+4OX6aivYLQX5+nU7sWerkSPlJLISBCv4aJlslKrCPmO1nQmohOHXQX3Cqz3g92T3D66blDS9wfmQXgnAGBzGnYrKe9yMcmTebWly8M1Ilalu8yXqy/FeTuSm07EU8fkebYJOwUz463q8CnV+pcnHBMnk4OwKMd2FCaWovt8Z5gWklSzaSm+F6Nbv2eVkAuFq9PF1lXqxk+cFQRqOnYTNzw4GH1oRU0uLPFGXh/yoMa5kQRYMhkoHw==
X-MS-Exchange-CrossTenant-Network-Message-Id: df31c2bc-fe1d-4eea-247d-08df54b9c2f6
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB7707.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:28:12.8849
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W0xbGN20kkgg4CB5pUHnTtMrHSjub9ZNlgmNl2Z7O1/hOTo4UdMNoHOWAaky1HWoskZM9QpS2D6QtthvfZdH4Q30NgC85IMAVnWRI2Ef6ds=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7546
X-OriginatorOrg: intel.com



On 12/5/2026 6:22 PM, willemb@google.com wrote:
> Tjerk Kusters via B4 Relay wrote:
>> From: Tjerk Kusters <tkusters@aweta.nl>
> 
>> On 2 KiB build_skb Rx rings (PAGE_SIZE < 8192, legacy-rx off),
>> igb_skb_pad() places the DMA start so that exactly
>> IGB_MAX_FRAME_BUILD_SKB bytes (1536 on x86_64) are left before
>> skb_shared_info, and RLPML, or the PF pool limit in VMOLR when VFs are
>> allocated, is set to the same value. With Rx timestamping on, 82580 and
>> later MACs write a 16-byte timestamp header in front of the frame, so a
>> frame of more than 1520 bytes (without FCS) runs into skb_shared_info.
>> napi_build_skb() then zeroes the start of skb_shared_info, which holds
>> the last bytes of the frame, and __skb_put() moves skb->tail past
>> skb->end.
> 
>> The MAC has checked the TCP or UDP checksum before that, so the payload
>> is delivered with its last bytes zeroed and without an error. Any
>> sender on the link can trigger this with frames of 1525 to 1536 bytes on
>> the wire, for example double-tagged frames or a peer with a larger MTU.
>> Any Rx timestamp filter is enough, as these MACs then timestamp all
>> packets. With XDP_TX, or XDP_REDIRECT to a device or CPU map,
>> xdp_update_frame_from_buff() hits the "missing reserved tailroom" WARN
>> for each such frame and drops it.
> 
>> Before commit 9cbc948b5a20 ("igb: add XDP support"),
>> IGB_MAX_FRAME_BUILD_SKB left room for the header. That commit fixed the
>> frame size at 1536 bytes and gave the rest of the 2 KiB buffer to the
>> headroom. Reserve the header again in igb_skb_pad(). IGB_SKB_PAD is the
>> same for all build_skb rings, so the headroom goes from 192 to 176 bytes
>> on x86_64 for 2 KiB and for 3 KiB rings, and XDP programs have 16 bytes
>> less for bpf_xdp_adjust_head() and metadata. It was already below
>> XDP_PACKET_HEADROOM. The frame limit, the buffer size selection and the
>> MTU range for XDP do not change. IGB_2K_TOO_SMALL_WITH_PADDING already
>> counts the header, so the headroom stays at least NET_SKB_PAD.
> 
>> That commit also took the header out of igb_rx_bufsz(), which is the
>> length of the DMA sync when a buffer goes to the hardware. Add
>> igb_rx_dma_len() for the two syncs. igb_rx_bufsz() itself stays as it
>> is, because it is also the frame size limit for XDP.
> 
>> Tested on an I350 with kernel 7.3.1 (igb in net is the same apart from
>> the treewide kmalloc_obj conversions) at MTU 1500, with the Rx timestamp
>> filter set to ALL. A peer sent UDP datagrams of 0xff bytes in frames of
>> 1521 to 1532 bytes (without FCS). Before this patch they were delivered
>> with their last 1 to 12 bytes zeroed, starting 1520 bytes into the
>> frame, and pings with a 0xff pattern of those sizes failed. With this
>> patch all of them arrive intact, also with an XDP program attached.
>> Frames of 1533 bytes and more are dropped by the MAC, as before. With
>> the timestamp filter off, and at MTU 3000 (3 KiB rings), nothing
>> changes. Frames that a VF sends to the PF, of up to 1536 bytes, arrive
>> intact with and without this patch; the MAC does not put the header in
>> front of them.
> 
>> This was found by the Sashiko AI review of another igb series.
> 
>> Link: https://lore.kernel.org/ 
>> all/179551973551.3135.7270095499525377709@kernel.org/
>> Fixes: 9cbc948b5a20 ("igb: add XDP support")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Tjerk Kusters <tkusters@aweta.nl>
>> ---
>> The Sashiko AI review reported this on v4 to v7 of my igb Rx timestamp
>> series; it is older than that series. Most recently:
>> https://lore.kernel.org/ 
>> all/179551973551.3135.7270095499525377709@kernel.org/
> 
>> This patch is independent of that series and applies on its own.
> 
>> At MTU 1500, iperf3 TCP and UDP from a peer run at line rate (938 and
>> 950 Mbit/s) with and without this patch, with the Rx timestamp filter
>> off and on, and the receiver's CPU load does not change measurably
>> (6 runs of 10 s per case, the differences are within the spread).
> 
>> The patch and its description were prepared with the help of an AI
>> coding assistant (Claude). I reviewed them and ran the tests described in
>> the commit message on my test bench.
>> ---
>>   drivers/net/ethernet/intel/igb/igb.h      | 21 +++++++++++++++++----
>>   drivers/net/ethernet/intel/igb/igb_main.c |  4 ++--
>>   2 files changed, 19 insertions(+), 6 deletions(-)
> 
>> diff --git a/drivers/net/ethernet/intel/igb/igb.h b/drivers/net/ 
>> ethernet/intel/igb/igb.h
>> index 8c9b02058cec..74e441a140c1 100644
>> --- a/drivers/net/ethernet/intel/igb/igb.h
>> +++ b/drivers/net/ethernet/intel/igb/igb.h
>> @@ -153,9 +153,9 @@ struct vf_mac_filter {
> 
>>   /* Attempt to maximize the headroom available for incoming frames.  We
>>    * use a 2K buffer for receives and need 1536/1534 to store the data 
>> for
>> - * the frame.  This leaves us with 512 bytes of room.  From that we need
>> - * to deduct the space needed for the shared info and the padding needed
>> - * to IP align the frame.
>> + * the frame, plus IGB_TS_HDR_LEN for the timestamp the hardware can 
>> place
>> + * in front of it.  From the rest we need to deduct the space needed for
>> + * the shared info and the padding needed to IP align the frame.
>>    *
>>    * Note: For cache line sizes 256 or larger this value is going to end
>>    *     up negative.  In these cases we should fall back to the 3K
>> @@ -190,7 +190,7 @@ static inline int igb_skb_pad(void)
>>       if (IGB_2K_TOO_SMALL_WITH_PADDING)
>>           rx_buf_len = IGB_RXBUFFER_3072 + SKB_DATA_ALIGN(NET_IP_ALIGN);
>>       else
>> -        rx_buf_len = IGB_RXBUFFER_1536;
>> +        rx_buf_len = IGB_RXBUFFER_1536 + IGB_TS_HDR_LEN;
> 
>>       /* if needed make room for NET_IP_ALIGN */
>>       rx_buf_len -= NET_IP_ALIGN;
>> @@ -421,6 +421,19 @@ static inline unsigned int igb_rx_bufsz(struct 
>> igb_ring *ring)
>>       return IGB_RXBUFFER_2048;
>>   }
> 
>> +/* Number of bytes the hardware can write to an Rx buffer. On 2K 
>> build_skb
>> + * rings the frame is limited to IGB_MAX_FRAME_BUILD_SKB, and the 
>> timestamp
>> + * header comes in front of it.
>> + */
>> +static inline unsigned int igb_rx_dma_len(struct igb_ring *ring)
>> +{
>> +#if (PAGE_SIZE < 8192)
>> +    if (ring_uses_build_skb(ring) && !ring_uses_large_buffer(ring))
>> +        return IGB_MAX_FRAME_BUILD_SKB + IGB_TS_HDR_LEN;
>> +#endif
>> +    return igb_rx_bufsz(ring);
>> +}
>> +
>>   static inline unsigned int igb_rx_pg_order(struct igb_ring *ring)
>>   {
>>   #if (PAGE_SIZE < 8192)
>> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ 
>> ethernet/intel/igb/igb_main.c
>> index 131df3e09ba1..67fd24d71746 100644
>> --- a/drivers/net/ethernet/intel/igb/igb_main.c
>> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
>> @@ -5084,7 +5084,7 @@ void igb_clean_rx_ring(struct igb_ring *rx_ring)
>>           dma_sync_single_range_for_cpu(rx_ring->dev,
>>                             buffer_info->dma,
>>                             buffer_info->page_offset,
>> -                          igb_rx_bufsz(rx_ring),
>> +                          igb_rx_dma_len(rx_ring),
>>                             DMA_FROM_DEVICE);
> 
>>           /* free resources associated with mapping */
>> @@ -9225,7 +9225,7 @@ void igb_alloc_rx_buffers(struct igb_ring 
>> *rx_ring, u16 cleaned_count)
>>       bi = &rx_ring->rx_buffer_info[i];
>>       i -= rx_ring->count;
> 
>> -    bufsz = igb_rx_bufsz(rx_ring);
>> +    bufsz = igb_rx_dma_len(rx_ring);
> 
>>       do {
>>           if (!igb_alloc_mapped_page(rx_ring, bi))
> 
>> ---
>> base-commit: cc7fe6e741730fef549e484379281736d32746f0
>> change-id: 20261127-igb-skb-pad-8d96ea0a6e05
> 
>> Best regards,
>> -- 
>> Tjerk Kusters <tkusters@aweta.nl>
> 
> This probably targets intel-wired-lan

Patch looks ok to me but since we missed our window, with the status 
changed, I'll take it through IWL.

Thanks,
Tony

