Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797968449;
	b=yF3ZEyPvDZrkMgcIA3ApRWlvD664o9KnuGFJ0EyfslYen1YN7cqzhsDEtxBAmALKVnxk
	 5LOzrrFB9BXS4xbnZAunLxkCOZ4fKguHTgtl0uOH7NH3hE8/pQWt00TVMbc5JSewYNL+O
	 A8oSvOFMD8ONRG4ByuNXkEozYpU28UoWpsG2AxpsH4+PxAtQbxnQybGtR+XcoCVDojIlu
	 teXSSbiXu33QwbacyqT1RCdekRBYPTywaNicwzrlfCvSuDk3/uTAgs+V317BXxfRwQ0aj
	 VoVfJdPqZ9GBI3AeUYHc+fM89bjGvPoDVGJYLNW0Kv5xLRNxiiThRfIE+pqXM6MHwRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968449;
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
	bh=4iFZAX/7K96UEYpdKSU4X43/xkK95YDhrhKNNhdCdvY=;
	b=tvmHh7rZSaQJ4GQrJ2kFAggvMuP6vez0kl5ErHxtrroTFKGo6glpgQhO1GYOHggtnqgZ
	 5ApGLY7mzgNVQlmMeezNYe/CQaegbg8RinXPEevXa61NzQTMpuUj3yEIwOCfIpxcgTBJk
	 1YOVCyCOZxyWf+5wsSeh2Fqr9H9wRjRAvjpfG+VkvClSBX66nedsIzXTFiUZJLYfSgGgv
	 ii82BcBqbpdqrXwaJy3RMUhp/9RJA4nX/KMknmNgA6ozBqSkVgpWnaje4s5EhyfrQnp+F
	 kU2h51RmP9EvSDuyUbb/RxyXcC6X8zjN/lueBOTql22rlw8IXvSJHaa48adsYyI6K3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kigkH5X7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42182606A31A;
	Tue, 22 Dec 2026 19:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42182606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kigkH5X7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797968450; x=1829504450;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=4iFZAX/7K96UEYpdKSU4X43/xkK95YDhrhKNNhdCdvY=;
  b=kigkH5X7SlG3GedWehmOQkDrL3DvIval3eJmI2x64PIp891XtbAyU6pk
   2mDqN773n0uhDBzX8RFBaqiURRjgA9CYJILMwWHb6PysqmtIE1ww5x5bH
   4kz5yYywMtb6nVRhG+bjM65OVLK8fmGExaZaBW2+pturRBIQ5Q65IpeWG
   Veisd0J81YPlrStQPI8ivxzaJSLj81/Q9fHJKmHveyO+a9y1COnD/n/Vt
   9cUekB75jdgfX2heyr6PnEpmWk6tBLdfMzPTm5gFNmL1UGe5PVN3LNlS7
   zYM+9p/SbLZ/dwoXC1jNEJjyyOYk4SNnJ/dYwh5lxSKa3EbtYC42q/XhI
   A==;
X-CSE-ConnectionGUID: R6MRP4wjTbSJ/PnqHuI1jQ==
X-CSE-MsgGUID: oxcqUkhPT+6w6s9fodwekw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6944842"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6944842"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:40:47 -0800
X-CSE-ConnectionGUID: 5N1Fq2SfT7yOTROEpCgaTQ==
X-CSE-MsgGUID: j00xrNgzTUe4z7KIKo4OGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19005694"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:40:46 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:40:45 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 11:40:45 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.10) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 11:40:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vvBxVIXxFFd7zQiQJbdjdGIEXnOR3WjLgzYPlUsiEV/6d33NmrNlJFyTLSJBVDDmRejuoWq9iKD8ohG4blOVGWfKIdYE4jzi51hVPwKbmVdNZvOKfK30uXw6k+nVLo75vG3rGIu92kqmD8OZzdXBn/4EZwA6hlvn7n1cVoT7zSayvcOjb4SNkutxDeconA1Lvwk2suzIzBjG1gqwaBjzZMQMDFnETEInosCiSHjJF7jKEvYgxz51z/UXm3Q7rxNspTzAp2XF5F7nU6ynbIaPQmF1uRMbVIGqCOB19i372yM99t/gTFDfZUuznLkB3BqTcZmCC2vFph9OuodHqHBIMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4iFZAX/7K96UEYpdKSU4X43/xkK95YDhrhKNNhdCdvY=;
 b=EIllEknxd0HQfSSpqHHo4IYVBX5QdBcf/Z4EM7FEZXAryX+qTmmtAxy/N6IJqFsD7BMxhBaPw3Zp3VcgDD4yR1FRwxmgALJaAjBVMmZcj1ek9Feyd8s0ehFIrpEihULK293lFgFwtJYF3H8phAopbnnM6/9WwDE3baPtg/yhw2d/9uqMyI0DJtmbqq4MZnWkn0M+zyj6gkcBXOiDi2M6kbYtv+xaIv0tAI0WhQDPgogVeuadiVHexrwUAsxTZO/F1eEYHEcBCIEuZU9uhTWqj1aPkwnO08msPnbJy79pi1tE3/L4xJUyQX/CsLe5ZKFgy9EvY4SmO3HNpiyruA0JCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3SPRMB0044.namprd11.prod.outlook.com (2603:10b6:208:57b::20)
 by SA2PR11MB5066.namprd11.prod.outlook.com (2603:10b6:806:110::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 19:40:42 +0000
Received: from IA3SPRMB0044.namprd11.prod.outlook.com
 ([fe80::346a:b587:2920:6b1a]) by IA3SPRMB0044.namprd11.prod.outlook.com
 ([fe80::346a:b587:2920:6b1a%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 19:40:41 +0000
Message-ID: <5c5f5d45-92ba-4a48-9401-a6da07f20c78@intel.com>
Date: Tue, 22 Dec 2026 11:40:37 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: set the Rx buffer length of AF_XDP rings
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Graeme Smecher
	<gsmecher@t0.technology>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<bpf@vger.kernel.org>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, "Jacob
 Keller" <jacob.e.keller@intel.com>, Alexander Lobakin
	<aleksander.lobakin@intel.com>, Michal Kubiak <michal.kubiak@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
	<sdf@fomichev.me>
References: <20261218190250.53230-2-gsmecher@t0.technology>
 <ayrIr4DPByXTjzfl@boxer>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <ayrIr4DPByXTjzfl@boxer>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0241.namprd04.prod.outlook.com
 (2603:10b6:303:88::6) To IA3SPRMB0044.namprd11.prod.outlook.com
 (2603:10b6:208:57b::20)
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
X-MS-TrafficTypeDiagnostic: IA3SPRMB0044:EE_|SA2PR11MB5066:EE_
X-MS-Office365-Filtering-Correlation-Id: ec5ad803-72d4-43b9-7533-08df60637632
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021135927099003|261102123227099003|261009223027099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: M7xJuD+UjeSz1klYbV4vxUoMyRAEt5hfzdp0u0czFDpDBLCpbukkLdxyEFJoWe5CrGmCba6W40WhLPXnYzDmGmgsGHJPxx7cOxC0uEwlpa7FeMujajDUYzLvnru7Jqf+NEe4J/3YFqWc0QSy/52Ok9VhN+583Ub/YOq6PQglJLFBVXVgyXd7J2MCJ+Dq1Eau6s8vtCjY7KNwPPMNfPCrDODT1tafY54zrroLoJLs7jUa8+PJ//fiuktfW7xONJSUwDaAJ5Dkxzd85LnJiSjPQ8VwkBulHyI/Cd6iFjbh443XslN1pauN6vHGZeR+qjY7vDR0rgU1KW0ByGm/ssgFD6slXJDTHMQAMTr25afiGf8scDMaiYRBGzibhvA3QgoHU/je+1mC4UAcLkM1+MZY8LiNpv/ZzOlRUkI/chA592ZoM0a9meF1b17WFoWd660/GiaTSqNo012rYaqF+KTHaar7XopIild81U8Npkc/6pRcJSSfsklZtETiHIvqDFoSW7R7ZkJ8MALj2eCp1AlH4JLp7frsPovKBEYLSCjar2eAH/LswKn9ozQ9rqNqAU7C0EcMPQNoR/3S/OGQSveDfFvQR0p+1ps1/NebQIWMs4ANU0tBL35anmjNAngFSIL+
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPRMB0044.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THFUTzNBUnE4OVU3M1VWY0FmMjM5RklzRVNmVFRtYkVDSGQwNHdjelRLMDFZ?=
 =?utf-8?B?bUlQc1hsWXJ1WnB2L09PNGI3eXVoQnl1OGgzak96M2xydTNsUEUzTlRZc2M4?=
 =?utf-8?B?R0ViSlo0cFJFc1psYlhkZ3UvMFNrU0NSZkEzN3RJMWV5VmRDT3MvYlJpbDY4?=
 =?utf-8?B?bGVGdXZZQmluQmgvKzI5R1RGSlNUSHM1R0hKSlNYTEV6NVhsS3g5MDhEeDIx?=
 =?utf-8?B?bWZVMmVZaDBVMm1DK2VuRlNpYkZCRzVzMlZERWg1eHJaekZpR3NZSE91Vm5O?=
 =?utf-8?B?WDM2dHRmQlV1UDMxemJ4RzA3THVHbnlGQ0dxQm4rQlhLVHlQaUhDeVFUWmpR?=
 =?utf-8?B?YWFobHptNU1KMGN2Z1JvYkNGRSsrSHNLN2dONHhsS3VvU1hTRXdobHRSTnpP?=
 =?utf-8?B?K3ZkVXFvc2VyaG5oTS9INHNmMUdLYXRIUlcxQVBkbm1ZL3NSeW9FOStRdzZH?=
 =?utf-8?B?TDhlTGFUdElwWDZTS3MzVlJIWS9XM3k4R0kvYWZhV0kxa0hoK0FVbW1nVGRD?=
 =?utf-8?B?a3lkR251UXVZbG5EOVluMmFtTE5kV3pFRWZLOUdReHRySDg4eEJZZi8ybk8w?=
 =?utf-8?B?OWJvckhZMm82NTBIYmYrS3VXcHFmK1dsc3ErbG11VEoxVVhkQXF6L1VUcXpO?=
 =?utf-8?B?d1UxTWx6WHFXdXYydEdsQnNkeW5FbDc5NnVyTm5BSUl3ZTV1M1BjbnNNUnJD?=
 =?utf-8?B?WkxKem1aNU5YOHVzK0U4UFk0dngzYWdvNTF2QWlvbnFSRTBIVWNsMThOVWVX?=
 =?utf-8?B?aHhIeEcwQVdILzU2VkJTYjRIMUpRMjArL0I0SlNQMTNoOGZ6R1I4Z1EvbFlQ?=
 =?utf-8?B?ay9yQU1leHZ3cHpmRXh4UmVSWUJwUCt0aE5KSXo2S3E0TTZlWVJEYktQZnJ4?=
 =?utf-8?B?ZjQ4KzZIeEtRTmNXcnowc3Q0OTJ6S3B1aFdoZjUrVXNpRWZTMnpZVDlEbDI5?=
 =?utf-8?B?SkJML1NhUlJBb1dSZkpmaVBMQ1BrRXFXRDZQeWFJY0VFeDJlaityOFVVWTVq?=
 =?utf-8?B?SXBpTjB6NXY3T2Q5b1R1ekEyZ3plbnR1VHFjenV3TjVuTFRXb3BiTE50UkZM?=
 =?utf-8?B?TDRSZFJEWjBOWXlHdHFzVFp0V01hQ1BZMnd0SHErRWRPSm9hdnBiZVRRWjFp?=
 =?utf-8?B?U2hVZllFUVBlTDJXYWlheHRjdCtJMk1kQnYvS2FNSXQxbytTNXlkQUxTdXBH?=
 =?utf-8?B?blNYUXFGbXhmYVdaT3RBcVM2dE9Za1BQREFvMmZrRmdELzdlUDNvWDdZM1JQ?=
 =?utf-8?B?SDcrYkJnbmFPNXlQMHduWHZZZWdsSGtaSlJVWTdUelF1TXdsZ09zVUQ3QnFU?=
 =?utf-8?B?eWM0TlJDemR6QmJ3KzMrY3Brb3hLNW1LZDJMK2lzVko5T1NET3ZZajhFUkdz?=
 =?utf-8?B?TzdmbDdrdnRuTW45QnVFeDhoWFQ2MWNKbldOV3V6a2pkMkg1MDZ2Y0NYbzR1?=
 =?utf-8?B?WG8wbkQzOHB6YWlLZ2J6MEhLRXNNTlRvUmw0Z0RhSTc5UVdWVU5paVJqVlZq?=
 =?utf-8?B?S09DSXlUZTNKOGw0VDRsb0JwcGdHd2ZJbWFEQitnYzd5ZEY2cVM2WjZIUnNk?=
 =?utf-8?B?a1dob1FtNmZnYUNzeS9PUUd5Y1hwcVN4ck14Z3Bydk8vbFlwRUlUOVdabW41?=
 =?utf-8?B?UHh2aVN6SFFoaXl3Q2VNWm1uSWtjNFcxRng3OGhLNmRuclNnckV5ZUs1ME1E?=
 =?utf-8?B?dWlHRkE4aWFNYTBGQjlLNFRVQjBGRng5aTd1enRIU2c0RHV6SFgyWHRMbzd6?=
 =?utf-8?B?RmthQ3Z2ZDhQL0F3NVV6RUlqLzRhU2pjR0E4dDI2RnFtM2JLVXFNTTNKTDRL?=
 =?utf-8?B?YmQzc3JQdG41ZHBLV1BnMWgyQ1hsbWhvS2gzQm9iNlBvQmhpN3JSN0JMMVhQ?=
 =?utf-8?B?WTROR0NjdUI1NklVM1RTRkgxRTltQVdYallKeTA5WjI0UkMwTzJlNnMrYVFM?=
 =?utf-8?B?S2gxeVhlZEs3U2VHSlZRSHdudU9ZN29wS21yVHFBY1l0b1Z2LzU5dHhCeU9t?=
 =?utf-8?B?blRZbGtQQ0RjZ1IybDJsMEZoanV0dVFRdkpNM2ZuQlZ5anNlUTdaWXpjQ29F?=
 =?utf-8?B?WHcxdUZHRUFWTTRlenJDcjZ5S3ovWmJRRnc2VXNMOHRaWlMxZXZHMGRrRFVv?=
 =?utf-8?B?YVAxZ0dybHFXZ1NyMjJkWXFTeHZHNlpTYlVleFJQZkJLUWxweVlhVTJtOGUv?=
 =?utf-8?B?UVljdFBJaUVwazFiUUllTG8xdzVDcnNqdWZjTVhQeW40eHhrN09KUE9yQ0lH?=
 =?utf-8?B?UDhCOGhOREhBN1E0TVV6K1ZaaEZQdlZoTFRKVjRndkpDWGp4S256eVBkVElx?=
 =?utf-8?B?cndYV3ZTWHFsS25ycWcxQ0czTUFrTEpWRWs1NFlIM3lLcEtZZFVsUTFaeFlC?=
 =?utf-8?Q?5hbXmNBl/J/esEvE=3D?=
X-Exchange-RoutingPolicyChecked: BVL8kuRRxlWxFla5gIiA8S9UQF3nReoTunT1aVjUOpNojFW/KMOYthDNIInrLK/RxrajqHWtp9VxFO+HM3Js5WS8M81zdV34OiDjbonvmvcKAmjSJhfVpzrzT0OfXyPaXYCt/is3mETKsrIlvp4ebkbEK98WNJeSnOtYGaAfTcs0FROFK+3oCo4myVhJuaNwlM8SUlVfeshzOls2mJwRsEK+WfmkCf9VX8v1GHcp1DoyTxXHmICe3aJe0AIwreYx+9yqTmdB5tMXJGyrFA7xvDz3mZMARY2yUg3lAxIZBaEIwBMXZD74rJb1Au43CR/wUfg15+nqWRzcBHDDznh5PQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ec5ad803-72d4-43b9-7533-08df60637632
X-MS-Exchange-CrossTenant-AuthSource: IA3SPRMB0044.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 19:40:41.2644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r5q19/5iPY7WEqErFjXFt/zpoG3/sE6LOYtDkm0jDqsuLLJBFwaUCvMEeiItFLNT9x1LQeFpaf4EgtjEQevWN4x3UEZoWCz9fI/cWXdTkig=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5066
X-OriginatorOrg: intel.com



On 12/22/2026 10:59 AM, Maciej Fijalkowski wrote:
> On Fri, Dec 18, 2026 at 12:02:51PM -0700, Graeme Smecher wrote:
>> Since the commit below, rx_buf_len is not set for a ring with an XSK pool,
>> and the NIC uses the value left by the page pool: 3712 bytes instead of
>> 3456 for 4K chunks. Multi-buffer packets then use the tailroom reserved
>> for the shared info, where xsk_buff_add_frag() can overwrite packet data.
> 
> I think this description is out of date now as we merged Bjorn's set where
> we move the skb_shared_info storage onto xdp_rxq_info.
> 
> https://lore.kernel.org/netdev/20261210075229.2611142-5-bjorn@kernel.org/
> 
> Can you update the commit message accordingly and send v3?

Could you also re-target it to 'net'?

Thanks,
Tony

> pw-bot: cr
> 
>>
>> With smaller chunks or with UMEM headroom, the NIC can also write past the
>> end of the chunk.
>>
>> With 64K pages, chunks can be larger than what the NIC supports. Limit the
>> length, as for the page pool.
>>
>> Tested on E810 by receiving 60 to 9014 byte frames, without and with 256
>> bytes of UMEM headroom.
>>
>> Fixes: 3a4f419f7509 ("ice: drop page splitting and recycling")
>> Cc: stable@vger.kernel.org
>> Reported-by: Alexei Starovoitov <ast@kernel.org>
>> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
>> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
>> ---
>> AI assisted (Opus 5.5).
>>
>> Independent of my other AF_XDP fixes, can be applied in any order.
>>
>> v2:
>> - Limit the length to what the NIC supports, for 64K pages.
>> - Don't cite 4c75f44bd87d, which isn't in net.
>> - Kept Aleksandr's Reviewed-by; the only code change is the limit.
>>
>> v1: https://lore.kernel.org/r/20261217184937.29985-2-gsmecher@t0.technology
>>
>>   drivers/net/ethernet/intel/ice/ice_base.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
>> index 3c44e112acf96..9a359dcadf7be 100644
>> --- a/drivers/net/ethernet/intel/ice/ice_base.c
>> +++ b/drivers/net/ethernet/intel/ice/ice_base.c
>> @@ -673,6 +673,10 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
>>   		if (ring->xsk_pool) {
>>   			u32 frag_size =
>>   				xsk_pool_get_rx_frag_step(ring->xsk_pool);
>> +
>> +			ring->rx_buf_len =
>> +				min(xsk_pool_get_rx_frame_size(ring->xsk_pool),
>> +				    LIBIE_MAX_RX_BUF_LEN);
>>   			err = __xdp_rxq_info_reg(&ring->xdp_rxq, ring->netdev,
>>   						 ring->q_index,
>>   						 ring->q_vector->napi.napi_id,
>>
>> base-commit: 484e57d2728ce26614e362891e2567e84245eab3
>> -- 
>> 2.47.3
>>
>>

