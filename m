Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795899257;
	b=XEq1YusxACGE9+ziLLM025P31cdBaBcNllgODUk5w8H2qSGzgH1fqeikfkW5GPD90gAF
	 Lt0hRnABBnf7QAYcoAUVKJq3j/gJ8SumRbkNQgqY9UPTiiSA1Jfuj+3/dhQPjm23mD7Jv
	 g39L41SLrE5nsR/CnAAO0QAJDQPTeHgwfIu9SM4uw/tXmZz/OILXJqEzy/5f8jnTcXN7b
	 f6ABG1zNtpNcs63WzpIghBhE165eS/NE5iVoPuUKeKqPY59lLGp8LXGX7llmxMO4MFM5g
	 F0Ps39nSUoYqTqsmgIcYYDtVsHvim1EZ43dgu5k7k/PX9w/IM4JIC/6upqyL7RIyNxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899257;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=NkOXGaet8oQbpJU/SRPirja6Ye66ILuYSSmlxVk5Y14=;
	b=ZJlQeVXWgQVxRrwc6wa8TboUPeN335KJv0XnRZnZITuUglguoglWhgUYHCYzag13/OWo
	 hyn72LIkqCSGUEl5g1lC7z5E1zJa1WB65fBHieZc/1ue+O9vVxCsPRxbI8/GxUH5Ut9BW
	 4ip+e4vbA7VIaiIdueJG7gulTlKYwPq2vLxUp4CeiscHbx/cK+6Sa5+hSOGIGDlB128tf
	 ZtX6+4RnpyIej+obXo2EtcRp0Tl4FQN5IRpZySGeMM6jXmzgSFrkSWs2nc8Ms2aqP09g2
	 idFjU3ka7m+mitV9zv9fDFlqfSkBHW6vjJixfCUdCwIoTQrkQAt+tZBiAu/irOy0YQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PX9mc+sV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66641606A32E;
	Sat, 28 Nov 2026 20:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66641606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PX9mc+sV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795899256; x=1827435256;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3DBGJ2cDjdGpJSpuf9nqh7i1Bw/x8/OQoLEUfH//bvY=;
  b=PX9mc+sVCFoElQ6RjGc3M3+dOUDT/eqJUuuHoUAskxu5KkwDS7FTlI4y
   WbCy8Rh/T8I3sLZd9MeXJLv3HU2IaRBsWfJTXzmhtt1F+DNUUusci/saz
   zJj+tAm7XNKgxUCNFLMfHnGNJuoHPltTYRpCdfXXM3xRzfbAEecXyoKKL
   MWP5ULJqTTVMxswOGz9WNINgbYbf/kvWPQTVwBKa2PkVwK+BM65pMrEUd
   0yCe3C5Yy9Mo6nErpdBeDKRsToO9jgPWvE3m+d+dGxw5q4fdYBn2FMq6P
   Y6G/OUDqX7j3rEZi7Vr5EEJlqlq20tHWN2FXk5SYd8kfoznP9nTk7wPL7
   Q==;
X-CSE-ConnectionGUID: dI1stDXsRwWea2ZihJkyUQ==
X-CSE-MsgGUID: o1AORuW8R9yXcaZ/LVB8lQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4775471"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4775471"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:54:16 -0800
X-CSE-ConnectionGUID: mHbJ/wRNSOuuyGAQkmQagw==
X-CSE-MsgGUID: cTJOMQ/VT3aDAEGhhQNcHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4128926"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:54:15 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:54:15 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 12:54:15 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.36)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:54:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bPhMyp+0LRETe2QimGrvKVIJPxWYmbhFeo/D8lclKWHcGJNPSoja71k64yDYkIK182vELxsAu3uzXddk4AAtdSz8nES0wo3Wngfa81kLuJugpo9IbxJ6i5HRMNYQB8VWeYI291e7Hb2pJBK09c0QUxmw0CJWM5PaLuvpEik4GjMEAJ2bqtJleYeVjFpnRvRoJ3+GtVyAB6zMPolVUKWzALyuCYpQnt8qifDdJwFdXJno6uk2Z0v4d58MMRL+7MBUi86bhGkmdv4Gi3v0aKTMRNjtPEzp2FzelslbqWOLuCYe25eKNHSZ3NwM7PNYn9sJgGQcco99l4v7tvQWvcZ/zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NkOXGaet8oQbpJU/SRPirja6Ye66ILuYSSmlxVk5Y14=;
 b=kkBqYnj7vVJaJ7/DERLJeBHZjJHoRk4ayBrrqYfvY5aLc+K4r0QwTgFcyUjlxwwTcMcrXXBT/7FoJg4JXtgNcJdOWcWBDzXL0C28v1nvJrj+WPpHNoOnfpTa8M7Aexm+g7PoOclV7mwSdQkZ17QLzMVCNm4gVYn7urKpHUZfa3ZA2IBLIYfJvZPGq+c5N+nssS6ARW758NTe/a5EGV+BsewZyfSLNj6AwpPyKuiszIKcosVQUX4gVlO6UtwozSBasWO489yS/MFAjyEmgF7pvBMTQ4vDiVxXs7gulqGQqYlcLRpBKq5p3Wqxnf2WddTYf3BPO2pdAkQ/6wzc+EvQ9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 20:54:09 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 20:54:09 +0000
Message-ID: <04253009-c56b-40c2-a418-a1a694210f73@intel.com>
Date: Sat, 28 Nov 2026 22:54:02 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] igc: return XSK frame copies on XDP_TX failure
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, Paul Moses
	<p@1g4.org>, "intel-wired-lan@lists.osuosl.org"
	<intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
	<kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "ast@kernel.org"
	<ast@kernel.org>, "daniel@iogearbox.net" <daniel@iogearbox.net>,
	"hawk@kernel.org" <hawk@kernel.org>, "john.fastabend@gmail.com"
	<john.fastabend@gmail.com>, "sdf@fomichev.me" <sdf@fomichev.me>,
	"Fijalkowski, Maciej" <maciej.fijalkowski@intel.com>,
	"andre.guedes@intel.com" <andre.guedes@intel.com>, "jithu.joseph@intel.com"
	<jithu.joseph@intel.com>, "vedang.patel@intel.com" <vedang.patel@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
References: <20261028084919.3059158-1-p@1g4.org>
 <CH3PR11MB566895B48741E76FDC7D8BF14DE56F2@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <CH3PR11MB566895B48741E76FDC7D8BF14DE56F2@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::7)
 To MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|SJ0PR11MB5815:EE_
X-MS-Office365-Filtering-Correlation-Id: b43c7802-2d36-4b5e-8128-08df4d91bf87
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: WrFTcapuPjsKA6Cz/U50YF6LdCdhhUCRS8DxQMZFxVm4DWa07aqYiFa9RwufZgRah1AlWK0afUbGMol85VvxVc7ZMwoDVA/8thdg0T+XQceoPWa+upBzWK1PTer4ZfeBchFTmJlVoCqmrqX78lI6YTtO03v22CaurI/qr7Y6gB3ZU6BjWO3hKoqeFP3IT+RL0J0sgkh0Vo2MzpZd05x37W8QdLIwj8JyCIRw66EEySKa2da3uxytsLH7+Icw+ok/zjKDvThstLnMp01IVtCTHzjoHXBQi62PFm7pVsZHU827gyT6t5X2nMXUSuzoD1hZAv7D/zQuOnHA4QsSBXRyJYb8/8IBjaymB5PxASf6XEiykn5Cg1BRtZSUvQ64SssLR9H3PfU+OyQ7LuhocQmx2hn4sFMnhN7AZxAuX+E/wBJGp6wKQ9x2Et9so4uK52sLONCpHmm4LWg4CRY4WpCb41CHx/kqF2FDJMaCezvqLQcNkIFVVO7qkWyu7LSvtIfJLcB4H+zw8Htq64I6eDKDIpanOeNJZk0q8kKa+Q5iyKYcEEumJfJZlaR5tWoEZ6HOra/euGVFI4yMNXldeq+ZYA+qYm/t+fQXt2kFStMvhzk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R1BaYlVZbWFjTmVkVHJrMlF5RFRpYUtYUWJ4WHl5Z0lGRUIyOTVRUW05cjRu?=
 =?utf-8?B?VExvWVFvL3JJa1lUUE1ya3p6alZUUk4rRFA0TDVzcE94UDg2NHkzQUxQRUpE?=
 =?utf-8?B?VnpDWHB6TFV4NDB6QXBVVzB0Uk85Rys4bFlvbFptTnRENWg5R0lXa3VMZUdT?=
 =?utf-8?B?N2lWU2tOcEhleHBoN2NNcWpDaG5QQXRXL1EyejgzZDlVaVdjUVRqbkkvUXpX?=
 =?utf-8?B?Tm5pRGFUeXNFdFJUQ1F0VFVWMHNmdnQrTjMrRlMzcmlyNGYyL3hPOWlpYS84?=
 =?utf-8?B?eTlycTJjRzZraU93cENScU9HMXkwNGlNNFZNcVJma29kNktONVNzQThKNzl6?=
 =?utf-8?B?dmtoUVpuUzMrc1cvTTg0czF3cVh2eWlMa29YZkJDUkNrSlo2QzVhRHhIMGtQ?=
 =?utf-8?B?NWlGVEtJZVZDcXZjWEczbmtwc2EvUWZ3MzBJZ0lMZFdoenlZdm82Q1plRjh1?=
 =?utf-8?B?RDc5U2x1a1UxSTJDeW5QK2VLZVNuU3BtbFZRUW5QMExkczZkQy81RCtpRC9n?=
 =?utf-8?B?ODhsbHp6OUVWSzNsSUlaZ0dkejhmK2l0eFVHNlNXT3ZjL1FETVF6dHhHVkRM?=
 =?utf-8?B?a0xDVmtGQzFaWGcwWmU1R24zT0pNRXFvb1Z3bENPUExEc2JIb0ZST3hRdnQv?=
 =?utf-8?B?V3RLUGc2cFBaWi9nSDBtVVdGWnRRVFlyNDdhY0YzQStvNTdWdVFKd2I2dXZv?=
 =?utf-8?B?cWRmMVdYMk9hVEkzSlRJNVdqWjZzUWNWTm5iWXhCUGowQUhvMTVocW9Ya0tD?=
 =?utf-8?B?NFNJTGZ0WUhYNVRZdHNMQTcyNEVlSUhqbmxmQ3FsU1dZZHF0S0kyWkpWU2VI?=
 =?utf-8?B?S29TWFArN0lMSDMrb0xGdkRSblJudUdZSjNtVFBWYU5lK1hBRkdJUWg4V3p0?=
 =?utf-8?B?akVsaFZtbWZOUkJEZTVnVnU3QmRVSkFkOHQzZGZKUEllQjczczdOYVh5eEd5?=
 =?utf-8?B?akxnRitwT1BFTXFQZlJtbkRKRXVPZjZJMENwZVNYS21VL2ZuM21RWExkeXVZ?=
 =?utf-8?B?STlOS2paWUR1VXJOQ1JIZlQzRnQycE9MS0QvN1RiVnlZNzZQRVlOalZDdkp1?=
 =?utf-8?B?Yk0rYWFnZk9JNEJob2pGTzZmLzRKTWFQQmNULzYyck9Zb3FOQzRteTR1Uk51?=
 =?utf-8?B?aElMdVlpN0ZqYmFlb2FmMWl0ZWYvYUxZLy83WE4zYWhxU3dSRTByYitsZ29M?=
 =?utf-8?B?SDlNWVRjTjV0Q05HWGlYdDA0aUFCdnJhNDExZGxTOTM4Y3dtYm5lZDcvc3lI?=
 =?utf-8?B?V1IvN2M2VWlyNE1KbXZBNFdYQmFITks5OHpkQlpBOTVTMGZ3b1VPeHI2N1N6?=
 =?utf-8?B?aW0ycmxaOU1Oem9HK0poUGxEMjczODB3K1FxeEo3TVd1T2RwTHY1M1UzVXlT?=
 =?utf-8?B?YUpQeVhLUjh4alFYSGFoM0hFd0k4Sk0zbjJTNm00WURKWnFpcTRueU5pOEw0?=
 =?utf-8?B?WWhLV0VyVmxLY0l1bHdGMDkzenFoOXFWZVZQSm9PMjM2dVVqSTA2d2NRWFFo?=
 =?utf-8?B?dVArTWE3dE1JQ0xwdnN0Qk5DZDRhWFR2eFlyQkkyQzhZdHJwaVVOS08zOFRy?=
 =?utf-8?B?cGRqaVRhUHozWWVsSStuK3hIamEzVThGamRFYzVxeUx6M3RJSVJRa09VRkk1?=
 =?utf-8?B?T3o2MFJ5c0t5NnI2TnUrbkhpVjA2UE9YSE1kRTdXVjZ5bVpMQ1dCYk90Y0xW?=
 =?utf-8?B?ZjRNajVsZHBJWGRVRFNJV2xZdE0yOW5kUUpBbkhTSEV3dkxkMkVyaW5uWGtU?=
 =?utf-8?B?NDh2YzhrejdnZ2YreE42cStiQmEzWjZQN1hWVitkZXV3OTFhbERENkZnK1pz?=
 =?utf-8?B?aVp4aVZ0bW1TOHR2OTVTSm9ZMzdYT1dxL1BNWUFKbHlkMVppMjkwcE43SVdl?=
 =?utf-8?B?QnhRSG1vbTMvMC9QMzR2L0xOczZTK3laNTMwaEMyVlpUWGVUUlFDS3pVOUNC?=
 =?utf-8?B?a2NxR3RJVkR3YUk0WDYzbzJ0SS9wMU56UUpCY1ZnRCsyVmk0bkl1RFlUMXo4?=
 =?utf-8?B?bnB6bURCTnE4ZUgvcEswbkI4blFQRlN5T2NkczdhY3M5ZmRnMGEzTHhBU1d3?=
 =?utf-8?B?RzA3WUg2Qmg0TGN5QTBYRGlPTFBucmJQeWRoNkY3TEw3Z0xCYXdhSUJaNzYx?=
 =?utf-8?B?czVSUkhFbXpnSDNXMU5Mak94NUZ6M1NXUlVRb3F6dllwanZPa2paNjZsZ2c1?=
 =?utf-8?B?cUhzUDRxalZSRWc4YURsTEV2aEFzZ3ZnS3UyRnptdWZmODQxeUF1eFo5YVh1?=
 =?utf-8?B?NHNscTF2Q3VoaFU4Uy90LzRGaVN1YXpZM2tpSnFjbENQVFdpTStVbnhIY1B4?=
 =?utf-8?B?eWFYZnhHVmllZU1XUXRmK3NsdmNjVytZUDgySzk4SDFDYm02eVJNdz09?=
X-Exchange-RoutingPolicyChecked: MYTGFfCwWR9s/prERydHMSWsjt26rqDGdpKaaLPXEIn7DmtO8bzuD4WTZImTGMar69SX7ua4Ny6MfTXbiEsJz2Qd45F/17SkRA4bXLvnhvcrRShWhIue/PyqUppaUB2K8vnvcMrX407u3UqS8V5MroU9p66QVNjx5ms0YyncWX/3kpG3Dcm5szmoLu5kVhDpGAQlkpN1knqD+NnpcfgB6Av8zPj9RuyTwSq4pPKJhmJTy6YVoAIMLpMuE//KpbytKhVZ8N6HunatiCkcLAtfVCQqL+NxGXd2qUjzVgjODmPwoqREa8fhVtFXGnqqX4VVXSz/F0mTEjMoN2EgCRYCWA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b43c7802-2d36-4b5e-8128-08df4d91bf87
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:54:09.0066
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vaqvN7TazSUNGJbmpekhQXQ953PDQ6DqkUrIsp7VmJ48q/+RxGYJupXfo7iZZ9Lx8GOgntFNsp1fCMRCe54yVZ5KX33l20xt8skd9qkC4Bc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
X-OriginatorOrg: intel.com



On 28/10/2026 20:31, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Paul Moses <p@1g4.org>
>> Sent: Wednesday, October 28, 2026 9:50 AM
>> To: intel-wired-lan@lists.osuosl.org
>> Cc: netdev@vger.kernel.org; Nguyen, Anthony L
>> <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; andrew+netdev@lunn.ch;
>> davem@davemloft.net; edumazet@kernel.org; kuba@kernel.org;
>> pabeni@redhat.com; ast@kernel.org; daniel@iogearbox.net;
>> hawk@kernel.org; john.fastabend@gmail.com; sdf@fomichev.me; Fijalkowski,
>> Maciej <maciej.fijalkowski@intel.com>; andre.guedes@intel.com;
>> jithu.joseph@intel.com; vedang.patel@intel.com; linux-
>> kernel@vger.kernel.org; bpf@vger.kernel.org; stable@vger.kernel.org
>> Subject: [PATCH net v2] igc: return XSK frame copies on XDP_TX failure
>>
>> Converting an XSK buffer to an XDP frame allocates a page and returns
>> the original buffer to its pool. If the TX ring is full or DMA mapping
>> fails, igc_xdp_xmit_back() returns an error without freeing the copy.
>> The RX cleaner cannot release it, so the page leaks.
>>
>> Return the copied frame on TX failure. Use the RX memory type so native
>> frames remain RX-owned on failure.
>>
>> Fixes: fc9df2a0b520 ("igc: Enable RX via AF_XDP zero-copy")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Paul Moses <p@1g4.org>
>> Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
>> ---
>> v1..v2
>> - Sort declarations
>> - Update the description to match the initialization order
>>
>> v1: https://lore.kernel.org/all/20261023141317.3904442-1-p@1g4.org/
>>
>> v1 testing:
>> Tested on Intel I225-V with baseline and patched kernels. Physical
>> pause-frame backpressure caused 46 leaked copies on the baseline.
>> With the fix, all 72 rejected copies were returned once and freed, and
>> all 192 copies were accounted for.
>>
>>   drivers/net/ethernet/intel/igc/igc_main.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c
>> b/drivers/net/ethernet/intel/igc/igc_main.c
>> index 1fb5f3cbe..d10dfbdb1 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_main.c
>> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
>> @@ -2488,6 +2488,7 @@ struct igc_ring *igc_get_tx_ring(struct
>> igc_adapter *adapter, int cpu)  static int igc_xdp_xmit_back(struct
>> igc_adapter *adapter, struct xdp_buff *xdp)  {
>>   	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
>> +	enum xdp_mem_type mem_type = xdp->rxq->mem.type;
>>   	int cpu = smp_processor_id();
>>   	struct netdev_queue *nq;
>>   	struct igc_ring *ring;
>> @@ -2504,6 +2505,10 @@ static int igc_xdp_xmit_back(struct igc_adapter
>> *adapter, struct xdp_buff *xdp)
>>   	txq_trans_cond_update(nq);
>>   	res = igc_xdp_init_tx_descriptor(ring, xdpf);
>>   	__netif_tx_unlock(nq);
>> +
>> +	if (res && mem_type == MEM_TYPE_XSK_BUFF_POOL)
>> +		xdp_return_frame(xdpf);
>> +
>>   	return res;
>>   }
>>
>> --
>> 2.56.GIT
>>
> 
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
