Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796651624;
	b=NcxjjXmf2s2E3abddxpCbAwu8o1ZDvPcL8rbU2oiy+FLYSH3UaGmEazcsFxQrEYY2uZb
	 +qLt191nn8eVszXUxxmhjhJUAzaGONwPV9052VO7zejzN2xTwQR0OOtQ+L/+X6EGB8B3F
	 gYaurRejR6RzEERRBi/RKUjAkrw/TpNewfVr1qhuw2fUIlfOMsc55gJwHIkDbCoHqgIHs
	 fIp4RhmtIzD+TkJuEj9joR36xNGhqOugi/z50k4xoNJluNCkhM3pkdy1z/Y0fvFcvRioH
	 4rSNgiQfYkUp7PClX78CfT3q1HQnYKJ6MtpmA6El2zdi5fBl5G1VT1cXLp1o2HSBAHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651624;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=/+mBoWZ555kX2FUnADIu8p7pIAy1xgdAAlgmYOcGuwc=;
	b=PII8NDKu9Y7MqFKbMKGFyfe6TvLjRUnlyAs70Vh/BGoP4KVwv9dN2HtTafnSfh0wY7c4
	 ZvVbOaf9lHql0HQtQQuMsP0+05G/iSh33l2sj0fS5oqbtJQXxgSfbESpBug36urGhjrWH
	 u0lUdJ6N3y7QenHaQYecnBZ7BOhYb3y828i6Q+tpUaxuiPEU38Y/R0q6WhzTQkh3/fcKU
	 kF46Dlf9chAv90Nh8OLLleJyGwNBuG4KjGHu2Yo2uG8gPMpYT1eDPeVs0NJSzikXpEXOw
	 Z8GF8MZzrzXxcxKTE6vtadkaFWuaA+MmVuZgzsqf1oAdSHPzPDDw9LoHZPm3F6aPGxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mrpmhyoI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.68
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013068.outbound.protection.outlook.com [40.107.201.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A7B606A31F;
	Mon,  7 Dec 2026 13:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A7B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mrpmhyoI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PcRGbqDabLLJzFNVOuNHKPifUApoR8OVgv4SX/BrRk+jJxjf+mbgNqTN6vHgqK7bVG8w+00kL6DTIH9ibIQjOILvhW5lgV2G5dSCV5hJ+0Ff58L1nhG1pCc5sw+ZB4u1rBBWOSqt5qdhLJW3myMZssIuzs7UqiFro2N/OJKV67pOXMbm/sgt6bEVKC3LSWg59mjUFwI+OgyfTXVLclsNZ1tILjXNdsuxhWC1Pm1S+BQS/NwtB30kLAx6UlAZun+xDBijiA5uqgoE3n05shvyIirQX4+t+41P/SEg7+A29eEopoVYPS7ipuO+mFYY5RfjQ/1wUxEFqCfsKG5kS8R/cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/+mBoWZ555kX2FUnADIu8p7pIAy1xgdAAlgmYOcGuwc=;
 b=La8V5WmAy6VGYXitAmff1Y8p7N8vR+U6ex0Kwby46DliyYtrBu92G38MAY0PME6SqNZH+PUjpAo7FJQrmGIN92A4GpR5jh/ZMDxdocXxOSZiTMEwDWHj12+ABDspgz7dkjgM0jziJ+7Z7A/mB3hOz2U2pue99aS19U5W61cEtBzpzOm1yzd9oUFgW/KsAZ6sWyExKHQ46cSacjKdL2pjAf1vs4kdX/mbAiuhopxsZ/+YB+kZYhQ8JP/k33bxxmmSCmWm33wlHFBPbnGauw/GeLGvPBGrhLuNPdthZMVHh532vDlqXemTfak6WUuj6RWwZXPGeCDDVnQYhEnRAMI4Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/+mBoWZ555kX2FUnADIu8p7pIAy1xgdAAlgmYOcGuwc=;
 b=mrpmhyoIccrtog99InxvY5f7U0RWRPljmznOhvyCWr4oDyliEelIkA1hEKkhW81dYyMH6PTIB5F+6Ii8mqKZpj3ZzfciaCwRHnNPYD5bTKAGattXzlcBmAA18pN0SCQUwGcd/t/n7iCPBwjWc/R4XC41gxGkBZvnPc1OhEy1HhZrLcPibnLCi47/lPQPuJp3OJsaL0nW+aHBlOGwZK2ufKmB16Q1LIkpwJuv1qnQrOeTRQer0Eun0EpLOBbrT/odL8S8kOQ6BfsoYufE1l6pa66JWeH9ouy+NIW6Bo9fZGgf5shkqffxlEfeWJE/qQ+0fIsMX+xQ2TzsLYfr89quYg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by MW6PR12MB8736.namprd12.prod.outlook.com
 (2603:10b6:303:244::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:53:38 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:53:38 +0000
Message-ID: <c40201ad-406b-45f6-9177-20fdc3a66f70@nvidia.com>
Date: Mon, 7 Dec 2026 14:53:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5 4/4] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org,
 =?UTF-8?Q?Cl=C3=A9ment_Lecigne?= <clecigne@google.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>, Michal Kubiak <michal.kubiak@intel.com>
References: <20261207103558.3530745-1-bjorn@kernel.org>
 <20261207103558.3530745-5-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261207103558.3530745-5-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR3P281CA0082.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1f::8) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|MW6PR12MB8736:EE_
X-MS-Office365-Filtering-Correlation-Id: d28c5e44-58b8-4734-7430-08df54697e7f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|5023799004|11063799006|6133799003|261009223027099003|921020|22082099003|18002099003|56012099006|261022105027099003|261102123227099003|261102130727099003|261021123027099003|261026121527099003|261021121427099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3bq2H2m+JaqypJxE82Ma3qRPaMkc2t1QYPOBPvY253C19ZWbzjOaHxiduK4qSaW+a7DiqkaLZOEIWCzuHj/gVmz813RRlM+QUS5Od+lPqtzr2mqLu5Z2tXhg8k12Qj4bYu7XMhCgD8Pd2RF1cA/ROD4axspnIAokh5soDeYJq1tG6VXOLwVgPV5KCYb3FmqoB3/0ygMilI/8216RdHRY+HsKxMKiKV5iY2F8V2/6D1FjD3wgi/oU1Z5Cj+Hen3hcDnX3MmbofwYqfiNSHYV28wXHA8amFY1eveJiMEkTsjik5EmcYlmPNXvaARf5Cz7hQu3D1RWi58tx02blbh27VrDBWBvGkoeLhOHBsERyA53VxZpbifLT5npnvEtcHspjZBnvUStIZR4xYRkpt/Er+FmtGlns9Vhylm+lUu8d+J4aOtYnitvdVRwzs7AKIvXmwotlkdfKeSUwmMDpQsBO29Njg2zPqz4B+4TUfZXcDCd4wYyo3wW63L/RCiZx/f362V0hkc4ycrAiQyj4R+x8ifFVZ6CqSeceCBpKwlaIKqtRHMUvnopeSHsWHnU6SWx2hAJhrs9WiFykVRzFz1WyjXWvkAV8O0N0+L1sCd9ACJQRuMaISOlxaL6xC+8lvt47tizs78vawyqceC1L67kwFSaqN5DVN1CMLpR+KKjUpwlHGzrtNRC3DgS3pN9YiSCBqo3slib/eM8Zhwbcqy9uIw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(5023799004)(11063799006)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261022105027099003)(261102123227099003)(261102130727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?THl5eTVMdzFpZ2VJMTMxT1VYYVk3UC8rSVdpZGJoNHM2dkN1SVNCR2NkQVU5?=
 =?utf-8?B?M1ZtVDJGYy9yeWtjYmo5NHVCb3VRUDlpOTNWRFV6eDdMR29CNzB3bmZvMzJV?=
 =?utf-8?B?NWNRU0QvekVmNGVhcVVhMndCMkxVdXpuam5uaWE4VElNZ1Y0ZDFXRG1mYXQ2?=
 =?utf-8?B?N1VhaXZQUWZMNTV6cGNYbjJZTzZVSFQyR3ZtVEJBMmVCR1J1eXByV3ZNd2hy?=
 =?utf-8?B?Unh3djdKV0ptNlNXeExPb3dheEsyQUJqTms5czhlZ2xTR0lZRkR3Qkp6aXNJ?=
 =?utf-8?B?RmJqOXQ0aEdub3k2Q0x4TXNINUZSUDg4QWhuTy9paXIzcUJKZWFLVUo3eFlD?=
 =?utf-8?B?YjFqaWM5VGs0UitsQ21XcUFyTXkxUzBUUDB5TlZPeXFpcFJJYjJMcldYYk10?=
 =?utf-8?B?aHZFZEJ3RGZudGRKWTFWZ2xSNlpJQUhGV2EwaGtrZC9iL1pBSUFUMTdadzVj?=
 =?utf-8?B?RENWN2pDejVvTVlrQkZGSzNMZW5SMjU5WVk3S0ZXOHVLcTkySXhNS2Jic0dO?=
 =?utf-8?B?ZXdzWDlPWG90NXBlTWtjUU9mMCtYTTFsUmZmMm1LVjFtVk1UakRvbS94Qngw?=
 =?utf-8?B?MmpORG9BM3hjRVlCeGlBQUc3WDN0SnNhMXBidFJsR0ZOZ3V5dzlReE9sTy80?=
 =?utf-8?B?aUJ3MTc1RHQ4ZzJlTEdUS290b3Z3ZStTOXVFb2VzdkdMVUlvVmVCeFFUZFpk?=
 =?utf-8?B?VHB4QVZwOTBGc29XSFBpK05WRDVOZ3JrenQrVjJtRmhad3NTcUpBWVFjWmFt?=
 =?utf-8?B?cHJQaWtqTWhnZmF4UTBjZWlmZ0k3RVNSS2I0MC82dkUycmVra0lGS2NHL2dE?=
 =?utf-8?B?UTU1ZWkwaCs1d3lpYWdFL1ZpQUJVWlA1M3JmWmU1Skkwc3FrS1MvVFFKdUFD?=
 =?utf-8?B?QWdvVks0RzR1RnVSM1E3NytxUHlHdGR1Uis3ZVdZK3FBdytQL2tSRkJvTWhH?=
 =?utf-8?B?bDhuWHczWG9RK1dCR0tIMFljcWVZOVhNbXBra3p5WUYvS2V5K1NXSjBmcThV?=
 =?utf-8?B?UXl2SFZUazlDeHNHVzNrKy8xOG9TTDBIK2dGS1hnZ210RHpCU3Q2dnZTMXQx?=
 =?utf-8?B?Sm53UzdPN0FibUN5czhYRlA1UTVURXlqRXk4SUxkY0kvbHFkUWdNMjVqd3RE?=
 =?utf-8?B?MFEzb2VZakFCVWhkYkd4VFZNcE1QMnJuMUdVVXJNQ2tMNEhQcFpLaDREbDlz?=
 =?utf-8?B?V0hGOGE3QzdjY1JSeDRYKzdORjM3bENoTnd1NEJXY3RTbUY0cG00NVFTSHNn?=
 =?utf-8?B?UlNhRE9GMHVBc2hxWENKN0ZWK0t6dkM2NVdaOVNEeVpQRExBZXVobW5adW5O?=
 =?utf-8?B?N1RDcnYxZGMwamdVRnVTSmx2akFiQ3JneXZkVG0vWWNPRjZKYWJBRVJHT000?=
 =?utf-8?B?MGF4WklzWUcyb3NrdERjZWU0ZUhlZC9ORk16MWxLV2sxS1VPM1FpNW5HbThD?=
 =?utf-8?B?KzlXWlc1TXNCQmY1UW1vNmtydTliNUpsUEtWcHE4cm9hNkZlcXpHMFQrY0JT?=
 =?utf-8?B?STZ4YlBSd01KcE83djZPSGJrTmZjem1haHNuMDRsWkxreW5xVU9POWs0dmxm?=
 =?utf-8?B?ZldBa0dpdlJscFdhK1NSVXZ5V3lSUllhb20xa00xSHB6WEVaYktGakFxV1ht?=
 =?utf-8?B?bUNibk1NczRkdGtCcmZhTGlaeUFjOTZONXBxSWltZ1hDcGk3cHJkMXFaczRE?=
 =?utf-8?B?enZEaGUyZTNsSnJOUklZaHZhY2d1enF1dkljMnVZU3NBQWU2cjA5MWp6bC80?=
 =?utf-8?B?Wms5dThZdmlaQkhyZThGRWo0cTFRdDBVb1dxLzRKaTRzR3BRbVM3TStmMHdw?=
 =?utf-8?B?dUpNbFZsdlJ6UVBWbUJKOUhxb00rMUNyMkliZEZQOG5jditIZUhMU2E4ckxZ?=
 =?utf-8?B?SldxYVBUSi9VdENrdHlSM1FvbyswZ1ZnQVhXVnRsZXVOV2hwNDh6cjJkNEVF?=
 =?utf-8?B?Z3lmZWo0YWlGVkV6VXVSL3VLZHhuWCsxQmJHWXZ4Y0lWdzlJSWJrY1FCRXZG?=
 =?utf-8?B?Mlo4QWNCbHhKUDVJc1ViMHlEcGNvMXVNRjlyT040Z3Y5bEdFeGFPQWN5SC9l?=
 =?utf-8?B?YmdUekZrR2ZLMDZrUXZCUGNLcXZpeGtKWFpoeUZnTVliVVVLcVJxK0Y0Wk0x?=
 =?utf-8?B?Y2pxeHJad28xM0VkUGVkOGNVeVVINHRxcjgwVDBUbC8wc3R4d1lwWUNVa0tN?=
 =?utf-8?B?QU04ZUQ2WERkV3NqRHMydVprQ28yQUpmRG5LQjZQYWlFYWgxMVpYWVF4dUNU?=
 =?utf-8?B?bFVDb01NbjBCUER4VW9TWkVRYlR6WXM3dGxKUFAzaEgzWEgzVFl6b0d0dlJl?=
 =?utf-8?B?ckxBNVh2Z0J0ckx4ZGxOTlc1OGpnL0plVnhzTmZ4RVdMZzAxSC9Fdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d28c5e44-58b8-4734-7430-08df54697e7f
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:53:38.1534
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AvfumPi6Gdny0ESS1SdbjlPvyxdKCxvn4qI1Fa16WX7+8HJWg2jg9yZ6svEZqQkExa84JlGsX3f4UAIGWMQxtQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8736

On 07.12.26 11:35, Björn Töpel wrote:
> A multi-buffer packet received in zero copy keeps its shared info, the
> fragment list and its count, in the tailroom of the UMEM chunk of its
> head. Userspace may write the UMEM at any time. A forged page, offset
> and length of a fragment make xdp_copy_frags_from_zc() copy kernel
> memory at an address userspace picks into an skb, and
> bpf_xdp_frags_increase_tail() clear memory there. A forged count makes
> the next fragment land up to 4 KB past the chunk. This needs
> CAP_NET_RAW in the user namespace of the netns, a zero-copy device and
> a socket bound with XDP_USE_SG.
> 
> Keep the shared info in the buffer pool, which outlives its buffers
> and the queues that point to it. One shared info per pool is enough,
> as a pool builds one multi-buffer packet at a time. Buffers carry a
> flag for this, set again on every reuse, as drivers may clear it.
> 
> Multi-buffer pools now give the device the whole chunk, as
> single-buffer pools already do. Every UMEM accepts a larger headroom,
> also in copy mode, and bpf_xdp_adjust_tail() can grow a zero-copy
> packet up to the end of its chunk.
> 
> A backport needs the earlier patches of this series.
> 
> Found by an AI code review agent, in its review of another series. Not
> triggered at runtime.
> 
> Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Fixes: 24ea50127ecf ("xsk: support mbuf on ZC RX")
> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
>  include/net/xdp.h           | 32 ++++++++++++++++++++++++++------
>  include/net/xdp_sock_drv.h  | 26 ++++++--------------------
>  include/net/xsk_buff_pool.h |  2 ++
>  net/core/filter.c           |  2 +-
>  net/xdp/xdp_umem.c          |  3 +--
>  net/xdp/xsk_buff_pool.c     | 20 ++++++++++++--------
>  6 files changed, 48 insertions(+), 37 deletions(-)
> 
> diff --git a/include/net/xdp.h b/include/net/xdp.h
> index 07231adfb5f8..052402766988 100644
> --- a/include/net/xdp.h
> +++ b/include/net/xdp.h
> @@ -65,6 +65,10 @@ struct xdp_rxq_info {
>  	u32 reg_state;
>  	struct xdp_mem_info mem;
>  	u32 frag_size;
> +	/* Shared info of buffers with %XDP_FLAGS_SINFO_EXT, in the XSk buffer
> +	 * pool, set by xsk_pool_set_rxq_info().
> +	 */
> +	struct skb_shared_info *ext_sinfo;
>  } ____cacheline_aligned; /* perf critical, avoid false-sharing */
>  
>  struct xdp_txq_info {
> @@ -81,6 +85,13 @@ enum xdp_buff_flags {
>  	 * XDP program is not attached.
>  	 */
>  	XDP_FLAGS_FRAGS_UNREADABLE	= BIT(2),
> +	/* The shared info lives in &xdp_rxq_info.ext_sinfo, not at the end of
> +	 * the frame, as userspace may write the frame. The frame reserves no
> +	 * tailroom, so the data may reach its end. The pool builds one such
> +	 * buffer at a time, so a consumer that uses the shared info later
> +	 * must copy what it needs.
> +	 */
> +	XDP_FLAGS_SINFO_EXT		= BIT(3),
>  };
>  
>  struct xdp_buff {
> @@ -178,17 +189,26 @@ xdp_prepare_buff(struct xdp_buff *xdp, unsigned char *hard_start,
>  
>  /* Reserve memory area at end-of data area.
>   *
> - * This macro reserves tailroom in the XDP buffer by limiting the
> - * XDP/BPF data access to data_hard_end.  Notice same area (and size)
> - * is used for XDP_PASS, when constructing the SKB via build_skb().
> + * This reserves tailroom in the XDP buffer by limiting the XDP/BPF data
> + * access to data_hard_end.  Notice same area (and size) is used for
> + * XDP_PASS, when constructing the SKB via build_skb(). Buffers with
> + * %XDP_FLAGS_SINFO_EXT keep the shared info elsewhere and reserve none.
>   */
> -#define xdp_data_hard_end(xdp)				\
> -	((xdp)->data_hard_start + (xdp)->frame_sz -	\
> -	 SKB_DATA_ALIGN(sizeof(struct skb_shared_info)))
> +static __always_inline void *xdp_data_hard_end(const struct xdp_buff *xdp)
> +{
> +	u32 tailroom = SKB_DATA_ALIGN(sizeof(struct skb_shared_info));
> +
> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
> +		tailroom = 0;
> +	return xdp->data_hard_start + xdp->frame_sz - tailroom;
> +}
>  
>  static inline struct skb_shared_info *
>  xdp_get_shared_info_from_buff(const struct xdp_buff *xdp)
>  {
> +	if (xdp->flags & XDP_FLAGS_SINFO_EXT)
> +		return READ_ONCE(xdp->rxq)->ext_sinfo;
Future improvement suggestion for CONFIG_DEBUG_NET: track the xdp_buf
owner in __xdp_buff_add_frag() and check it here against xdp. To catch
places that assume that sinfo is not shared. Does it make sense?

> +
>  	return (struct skb_shared_info *)xdp_data_hard_end(xdp);
>  }
>  
> diff --git a/include/net/xdp_sock_drv.h b/include/net/xdp_sock_drv.h
> index a40ad3f90f13..ec74bf3ffa51 100644
> --- a/include/net/xdp_sock_drv.h
> +++ b/include/net/xdp_sock_drv.h
> @@ -41,11 +41,6 @@ static inline u32 xsk_pool_get_headroom(struct xsk_buff_pool *pool)
>  	return XDP_PACKET_HEADROOM + pool->headroom;
>  }
>  
> -static inline u32 xsk_pool_get_tailroom(bool mbuf)
> -{
> -	return mbuf ? SKB_DATA_ALIGN(sizeof(struct skb_shared_info)) : 0;
> -}
> -
>  static inline u32 xsk_pool_get_chunk_size(struct xsk_buff_pool *pool)
>  {
>  	return pool->chunk_size;
> @@ -58,18 +53,7 @@ static inline u32 __xsk_pool_get_rx_frame_size(struct xsk_buff_pool *pool)
>  
>  static inline u32 xsk_pool_get_rx_frame_size(struct xsk_buff_pool *pool)
>  {
> -	u32 frame_size =  __xsk_pool_get_rx_frame_size(pool);
> -	struct xdp_umem *umem = pool->umem;
> -	bool mbuf;
> -
> -	/* Reserve tailroom only for zero-copy pools that opted into
> -	 * multi-buffer. The reserved area is used for skb_shared_info,
> -	 * matching the XDP core's xdp_data_hard_end() layout.
> -	 */
> -	mbuf = pool->dev && (umem->flags & XDP_UMEM_SG_FLAG);
> -	frame_size -= xsk_pool_get_tailroom(mbuf);
> -
> -	return ALIGN_DOWN(frame_size, 128);
> +	return ALIGN_DOWN(__xsk_pool_get_rx_frame_size(pool), 128);
>  }
>  
>  static inline u32 xsk_pool_get_rx_frag_step(struct xsk_buff_pool *pool)
> @@ -152,7 +136,6 @@ static inline void xsk_buff_free(struct xdp_buff *xdp)
>  		xp_free(pos);
>  	}
>  
> -	xdp_get_shared_info_from_buff(xdp)->nr_frags = 0;
>  	xdp_buff_clear_frags_flag(xdp);
>  out:
>  	xp_free(xskb);
> @@ -226,8 +209,11 @@ static inline void xsk_buff_set_size(struct xdp_buff *xdp, u32 size)
>  	xdp->data = xdp->data_hard_start + XDP_PACKET_HEADROOM;
>  	xdp->data_meta = xdp->data;
>  	xdp->data_end = xdp->data + size;
> -	/* Frags flag is cleared when the frags of a head are released */
> -	xdp->flags &= XDP_FLAGS_HAS_FRAGS;
> +	/* Frags flag is cleared when the frags of a head are released. The
> +	 * shared info stays in the pool, see xp_set_rxq_info(), also for a
> +	 * buffer whose flags a driver cleared.
> +	 */
> +	xdp->flags = (xdp->flags & XDP_FLAGS_HAS_FRAGS) | XDP_FLAGS_SINFO_EXT;
>  }
>  
>  static inline dma_addr_t xsk_buff_raw_get_dma(struct xsk_buff_pool *pool,
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index 02e89350faf9..ef4bbf7f66b9 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -95,6 +95,8 @@ struct xsk_buff_pool {
>  	 * destructor callback.
>  	 */
>  	spinlock_t cq_prod_lock;
> +	/* Own cache lines, as zero-copy multi-buffer Rx writes it per packet */
> +	struct skb_shared_info sinfo ____cacheline_aligned_in_smp;
>  	struct xdp_buff_xsk *free_heads[];
>  };
>  
> diff --git a/net/core/filter.c b/net/core/filter.c
> index b7d38b075ef3..d1c618a546fb 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -4522,7 +4522,7 @@ BPF_CALL_2(bpf_xdp_adjust_tail, struct xdp_buff *, xdp, int, offset)
>  		return bpf_xdp_frags_increase_tail(xdp, offset);
>  	}
>  
> -	/* Notice that xdp_data_hard_end have reserved some tailroom */
> +	/* Notice that xdp_data_hard_end may have reserved some tailroom */
>  	if (unlikely(data_end > data_hard_end))
>  		return -EINVAL;
>  
> diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
> index ad72bd96905c..de8a2747ac9f 100644
> --- a/net/xdp/xdp_umem.c
> +++ b/net/xdp/xdp_umem.c
> @@ -195,8 +195,7 @@ static int xdp_umem_reg(struct xdp_umem *umem, struct xdp_umem_reg *mr)
>  	if (!unaligned_chunks && chunks_rem)
>  		return -EINVAL;
>  
> -	if (headroom > chunk_size - XDP_PACKET_HEADROOM -
> -		       SKB_DATA_ALIGN(sizeof(struct skb_shared_info)) - 128)
> +	if (headroom > chunk_size - XDP_PACKET_HEADROOM - 128)
>  		return -EINVAL;
>  
>  	if (mr->flags & XDP_UMEM_TX_METADATA_LEN) {
> diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
> index 5ec092f7cb6f..28bdc63551bf 100644
> --- a/net/xdp/xsk_buff_pool.c
> +++ b/net/xdp/xsk_buff_pool.c
> @@ -107,6 +107,7 @@ struct xsk_buff_pool *xp_create_and_assign_umem(struct xdp_sock *xs,
>  		xskb = &pool->heads[i];
>  		xskb->pool = pool;
>  		xskb->xdp.frame_sz = umem->chunk_size - umem->headroom;
> +		xskb->xdp.flags = XDP_FLAGS_SINFO_EXT;
>  		INIT_LIST_HEAD(&xskb->list_node);
>  		if (pool->unaligned)
>  			pool->free_heads[i] = xskb;
> @@ -125,8 +126,15 @@ void xp_set_rxq_info(struct xsk_buff_pool *pool, struct xdp_rxq_info *rxq)
>  {
>  	u32 i;
>  
> +	/* Userspace may write the UMEM. Keep the shared info in the pool,
> +	 * and let the device write up to the end of each chunk. A NAPI may
> +	 * still run on the buffers, so publish the shared info first.
> +	 */
> +	rxq->ext_sinfo = &pool->sinfo;
> +	/* Pairs with READ_ONCE(xdp->rxq) in xdp_get_shared_info_from_buff() */
> +	smp_wmb();
>  	for (i = 0; i < pool->heads_cnt; i++)
> -		pool->heads[i].xdp.rxq = rxq;
> +		WRITE_ONCE(pool->heads[i].xdp.rxq, rxq);
>  }
>  EXPORT_SYMBOL(xp_set_rxq_info);
>  
> @@ -229,12 +237,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
>  		segs = 1;
>  	}
>  
> -	/* open-code xsk_pool_get_rx_frame_size() as pool->dev is not
> -	 * set yet at this point; we are before getting down to driver
> -	 */
> -	frame_size = __xsk_pool_get_rx_frame_size(pool) -
> -		     xsk_pool_get_tailroom(mbuf);
> -	frame_size = ALIGN_DOWN(frame_size, 128);
> +	frame_size = xsk_pool_get_rx_frame_size(pool);
>  
I like the cleanup. But is this appropriate for a fix?

Either way:
Acked-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks,
Dragos
