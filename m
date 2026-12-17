Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506941;
	b=bW1sm64nSJ9h/yZfAT1UpZaw299JjaSCgOpQd+v8Z7NNUeSz8MKcBBDwo39mINX2VGsc
	 IjSG6tL5sestId+QoOIPbZI+9MDOysDx0n3DN4OPw8nk87VKhi+gdeDSZAupfvVp4GWvW
	 TzxumR56915MIuMnAv8Uy9zZZKfeQTJOvJUkjSgeS8mmGpjG+ghxef/2qp7h8THHwmsa2
	 8fHWVTPgPKYFFnN4UtjAaJz0nB8jbHsgJeRwmgc0T9R9bSkclgpFBETBXClW329OBfvxR
	 V5OpjVzvY/CIw5FH8IkPGuZsAtJj0ddQOTynITRbuxF+j+jOS0ERJ9r1CoLVZIIpqNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506941;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=rbJ2jIqXQuRwYilC6DaUA2na/SkvLQRqTPOLh/ti6pw=;
	b=5HeN8g40lo8StPb9Zvexxh8mzAPyv2o4EL5Tpkck45vvqzYXCmwDgKclhqNqT7b5MXkT
	 x04xT4VTS5kqBmwjxpyODj8p3ApSh3dHrKGn6WJNw7LMHv7FR0OqvlopYtQAguhFU5zIM
	 7O6TFKIxmGe+A/rrkX96eQmWgP1keyRizOZiUFSxpKLbDPi/Dpn0KLEQFMPIJ4jVSSmt3
	 s4zTTl3TQ2Uwqr59xnQA4ugKgRNx41wbc75A/ywcESNcEUVOhOW/bTunZHoPkRR4sP+WB
	 LV/ZgYqNVr9wnUpyeKChIWLKfLmOm3y4dkJxZL9f7mNVjzAgGHE1upoLzaeYnfvGBIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OL3VeZFo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BDC606A31D;
	Thu, 17 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BDC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OL3VeZFo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797506940; x=1829042940;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=rbJ2jIqXQuRwYilC6DaUA2na/SkvLQRqTPOLh/ti6pw=;
  b=OL3VeZFo+mljnMJNB1sZM78Z24YVyeQq5S3Y3DZXej6ck54lrZ+jvQOJ
   pfntMf7uHfVhllNFlmKG0rouhL8G60WJ81XP6LnVho1U5V3GqOxKYLzqr
   Iz+SORebx/aBzcESIuoGFvs7x8CEUXqFPSsvzLmnHdc+4CdVRjZJjJ+Q5
   WfQFmTQr+J/znHy/PsJbCAEvUI62Glfw/8eAD+o9M2reScuadGRf+pJWI
   hXy+0bq4/zA1+frh0nscQ2avOPMTRn0j0k/xF4CithxyKqTjApT4/XcQD
   Q8uXIcjhduYbIgTFC9Jh3K0BBRRnmNto+ZPQywge+DuT/5XCBL8rzRsby
   w==;
X-CSE-ConnectionGUID: iHrkIczeRo2cAZGBOKpaEQ==
X-CSE-MsgGUID: +aoOCkRpRkaqIu2W1ktOrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6633141"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6633141"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:28:46 -0800
X-CSE-ConnectionGUID: fUlOvd/EQTKh2O8OpgZVZQ==
X-CSE-MsgGUID: lP5pzB/KRFOudiqGpZf3Gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17888058"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 03:28:46 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:28:45 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:28:45 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.5) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:28:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=npOMjz/UchHIZ9Xrv8XU46wyOssUCP05zzlr8M7xQCc9uxYeNgrjWPTVVhWuVhTn4ydln+jDPUGddy3s6k8Sk9oo/skB6+2el9+9AoAT/MrveIR8qyYr70rIzBoJWGgFf50FnrqH7Kkbz0sCtLI1dwRmFK1aq/GOmxx22rZ0BzmiYzEX+n7ZPdwUaGEPQ3BxamqhGHruTVYFMz8RO7hSJBaEW2kHpSa4tTHbbJ6MmEgbv8LvquzXcpYebwnEYJHzB14N6q+yZDYhR2SRndXEwMvByVR1I7vXQ8FHhxRWFAqaIv++rIc2LBXTYVZ6oJcOHFBL27JR4RXrFk0O8U4BJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rbJ2jIqXQuRwYilC6DaUA2na/SkvLQRqTPOLh/ti6pw=;
 b=kJTYe7lG9LLW4IbkhRkSLvdxnVAFRh3QPwD94+8X+z8gw5UZeP9FgYa7LfICIUPlEWJUgtTuClZXKVdeYCngIJESHw5WQBs+f49NfBbwlkeWa5k79e4M8nPQBNuXDcwT0Y1BWOmcLHwa0rzp9EJnMgxwKZi9yFBokxN32fWSHQOe1D0Z7vA3+ANL4Hv5pSr6/n0w7ApytXzkOnSq7+t0C3FYEHkGhOI7kZhAIuPgQRBRxn+XXJbyfD5xNsfxx6xUxuo8xZvoZSkEQDHDNHshW8C/X/nufAp4SGONn7/iU5VnB4oVArs91cpPSBuRDiddtWHz8CJyiarZvW7cg1rUBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by DS0PR11MB6375.namprd11.prod.outlook.com (2603:10b6:8:c9::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:28:42 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:28:42 +0000
Message-ID: <0028eea3-5cfe-4dca-bcf6-30eb1f4b15a9@intel.com>
Date: Thu, 17 Dec 2026 12:27:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] xsk: use pinned UMEM pages for zero-copy Rx frags
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, "David S. Miller" <davem@davemloft.net>,
	"Eric Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
	"Jesper Dangaard Brouer" <hawk@kernel.org>, John Fastabend
	<john.fastabend@gmail.com>, <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>
References: <20261216102400.1409776-1-bjorn@kernel.org>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261216102400.1409776-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0305.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b7::26) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|DS0PR11MB6375:EE_
X-MS-Office365-Filtering-Correlation-Id: ede96dfd-f361-43b7-4fde-08df5c30e768
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|56012099006|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: xpH5yW8sPJBWhcCuFvAM3xZYyGGJn0PeLwa06/VBT1PWzlG87P+Nr1mKhVHs+pLjoTXQtc/bp+JaMLvIxumCrG/SLJRNewPJNrVdztqNz2Ry+9eTjo94pW1UA3sAQjPByqBtrrdaKBrRvLAdQlBXwVR2uy5C9x3zzcyFJkqLn5AHpY9PPrEade84ZeSU+OgN9pB+PzgEoprEBSwUjCXZcVqgJ91h7uqJwhaiPHcyy6Mmlpsnu7q2Ii/Ab+JYl+1gizog5qBgWc6rmIFntIQJL2/PMlaTXvkRpv9ghcmowpvwOsBGqD+k/Wa48l+tQIO+yLxetGt0ghfc1whnHZfthjyMThSZ3WBN8byeML6VYNsvVtB6U87SFGybcX14TMCwnzDAhrIVRdko/HachraEttZaZ3aykwr5QWS3G1N52QuWCFAX1CkJKqIcG7GQtneoJPX7pU7QJaBXsSKnndK8+VT7w7VuWBuxtqpzOBjfgqHx6N8B39dyVMjpC7NWr6uZS5NEP4o7Pl1LLEf2C6XbKkBpIy1K27VwC2AMdXAIGaewA2VUhL2RpQmp42IY4WDTsd8+OJCL2uXmXBDHisEZDSraQUW+6EroEMy9tj0eYmOm1sXQNrlEfaPb9XYq1h4Y0XPrGFB+6d6g8uqHx7uSyfOvJLc5qj0HjYkkse/oMio=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8718.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(56012099006)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2lDd1k4WmlBaVZ4QzhEalJ6cUVhV1hZUGQ3cjQwM2I3MGRXNEVadytDbVJn?=
 =?utf-8?B?ZDNQRi84aW5Mand2eFliRXkzamNpM1JVVmVKczVvbzJsK1dOdGUySFRtNE9N?=
 =?utf-8?B?VDlFSlVXYWtEbXZNYzdUVHh6V1JNMG1sK3lrNkFNU1dOVTdSN29kSkVTZmY2?=
 =?utf-8?B?dGlCSVVrd1JoQ3k5TTdFMjQvRVVpZTZEb2h1OWk5cDdKazlMTUxnMExBRWJw?=
 =?utf-8?B?VTU3Z25FRHB0RGZvb0xycnNjQ0RxMS9mVzZxWEk1TitnR0M2b0wydGs0NWdR?=
 =?utf-8?B?Qms2cm1nZ1laa3VsZVZJblllSzYrbjlBYnE4SkliR3VwWEhuTzcrVXVySmo3?=
 =?utf-8?B?YkIrbFpxVVJNbTNTNW9zb3JUOStjOFVGZ1NRMHl6UHJRbEd1eDhyOGd6YUtu?=
 =?utf-8?B?M2E2S2RWZE9NSXJNd2R5UDlPQTdFNzVJSnFRWml3U3VpbjZGaFp6SjAzRkpt?=
 =?utf-8?B?bmtEL05SK29kdXR1a2hINTRFb1BxVkdTVDRQdGRZT0QwRVIvNk5JN2VaOExU?=
 =?utf-8?B?TzNZNTF6amlveFlNbmhnY2NTNWc5bTBZRGlPUVFUTzNrbWhrLzRSbVFoWk5L?=
 =?utf-8?B?WUdhY1BibXBpRERzZGJ4OU1zMktUbkRtZjlmTFVqaFlZRW00bEJRSEFWZG1v?=
 =?utf-8?B?enhndllYVVhGdFltRlhIOHpXUTJPc3c1YzY2SFNUcVNIL05OKzJ6K2Iwemxv?=
 =?utf-8?B?MUhsUitZTTlRMXNJeDdHVVY1WGxiUnR2THQvcW13cUNDbnBMZWp3cTJlaHlD?=
 =?utf-8?B?TEVLUkdVZWwxWTFXSEpCSkNGSHJkRXNKSTFNc0Znbjk3cHE4TElRTXV3OUJU?=
 =?utf-8?B?VEhUUFdwV0xNanBqcHN4L1lzc3hWU3NybFQzMm9DUk1pWEhzcEhGL1ZJZ0M5?=
 =?utf-8?B?QXhHVVpvSENBOU1PTUR1a3FJaTRrdk5iRzdNYmVRN1RoVk10ZVNiNHhYOUtV?=
 =?utf-8?B?d2xXN1BzVGVzcTdxTE1yQzczWkVtS0U0aEdkSWpFMTZDN0xnL1VRMEpEekxt?=
 =?utf-8?B?OWxoYUgvdzl2c3Q5VkdxOU9wV0krT1RFV3lKNkU1cFFlN0NEdHRoWHdTa25W?=
 =?utf-8?B?dXg1cHV0U2hwTlR3Y2hqZ1NkdW9VbTNhejc2WkxKanhjSlo2YkpXVFZyWkdG?=
 =?utf-8?B?SERIbjlQTVBZS0N4RVdiY0JhWWpGRjdTNUFmL1diZlUxNGU5SXNKMXovWFNm?=
 =?utf-8?B?RktXVUY0QlVtaGpNMXROMkNDL2VsQndZbEdpRy8reXYxZ0ZIV3hEUmFpdnZG?=
 =?utf-8?B?VDlzZWNtL3VjZVBSN3llaU9oQ1dxNC9rdGcrQ2U1UDZ3c2RnbFlMZWFRVEVS?=
 =?utf-8?B?Wm4vQXd2TGFySE9hUlM1b3p0dldiS1BMMzJjYVJBNHdoN3grUHdySUhPTXEy?=
 =?utf-8?B?Wjl2ZUdiY0dwcTJPMno2L2JmTk5Fd3p1YjRIam5lS2JpT08wZkcvVFVMbEhP?=
 =?utf-8?B?K1VZa1JOUHVIRUdXK1hBbTMyWFY3cyttekgxeER5MWJSb3AyVzArWmxhUlQ3?=
 =?utf-8?B?YzFmbU40aWR1MHdtVVJINXlock1tL3YyZUtTUmdiVy9OWGpTM3JONkxZMER3?=
 =?utf-8?B?L0E3aTlwamJ6d3VEb3NSRjlRNTZzenk2ZG8wWk5WRkxCeG1VWVhTQ1BFWC91?=
 =?utf-8?B?SnNJc3RYbUFJSFpmeHJ2SVlFMVJqUGd5QVFzT3dNWTFpNEg3aFdUUzRnVTZO?=
 =?utf-8?B?QmpTVkR5ZllYRDk1Z3lvaWJKaDY2eVpCVjdlRmR4SUlKaUdJdmQ2Sm9CTHNR?=
 =?utf-8?B?K0k0RGt5RFVTcllTZnFhaGlCVUhZMHg5UzJXR2xrTnV5L2pTNWh2WDlsWGtu?=
 =?utf-8?B?M1VxbXNaSGN3aXN3U05yTlJGQTJvMDBkb1F5a01yN0Z0V3BKR09ianNrSWVZ?=
 =?utf-8?B?NkxNay9TZVNSa1JTMEtudlc4Mmpib3F3dE5lVFhCM092Mkoyek41NEJUMit4?=
 =?utf-8?B?eXVDeG9mUlFBbkxZYjZJaHpmcFVGaXhrTFNMVW9rd3RBUWJRUXNWUm02YXRR?=
 =?utf-8?B?clhXb29URXlaRzJVOG81cE12bkxmMmE3K1N6S05oSWpucUxhMU5FakdoMGdm?=
 =?utf-8?B?bExNNWRQMzBmS0NRTHY3K2lWM1UzT1g0L25PVmhpaUZoU2pPamI0WXBteVZh?=
 =?utf-8?B?NGJlaTJHUDlhUHF0UUZtVXRsYXpoVmg0b2NZTkhDeGIxYUlOcWFvYngzQzd4?=
 =?utf-8?B?cmZTZXJ3U1NkYjlVZjNjaUhyOElHWHpwV1pWSU1aVCs4QndRQW9FVkVjU3Bq?=
 =?utf-8?B?dGhTS0RrUkVMbk80M3I0U3grZGt0aUEwTXY0SzArL3liaVdOamNha3hjTmtS?=
 =?utf-8?B?enN1ME9wQVEzb1NhRk9JcEREa01yelNsUE9BR29lSXNBQXdKdXBqOFN3NWd6?=
 =?utf-8?Q?3MAp7s1USzJZc18c=3D?=
X-Exchange-RoutingPolicyChecked: ScA7nl3woEFSsry7Mz1pdn/nJ4isOWYuSHzpVotoVTmQKSPjNwn0nH/P2hGvLdSuPFGe1xbXhBbwVSlDqgH64udfHW7eEpD9pGiYA8w4oETReoaEOd/wWWBM0UDSf3hNvylyFKpStDm8NEExvebRl4kYLGM/0N3FSFsgUTWVb8Vy+uC4XKTZeQKx0oSFFdA8kQmRIf1jpRY2RGp2ovKjj296xJQkGx4ITgMxBQTaK/Cxb211gWRWcpJuBfr61l0eaX1iCiDng5ImID1rhwNXuX3qPOtFUw8k65Tw2lbw1dEBSlXSVrgho7i5koNMjgWShyozHzt2yZp1HpkEHRBncA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ede96dfd-f361-43b7-4fde-08df5c30e768
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:28:42.2381
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KjYw0qe335IJUF8n6lRL5ZHdPk3M2c4Ysyw5q774EHGVznwuWUqV3d1qpZm2pVjRkHUmANgYCbZrCsnEdW6mkR0oa5QxMhOTaSu1oI1fQ0M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6375
X-OriginatorOrg: intel.com

From: Björn Töpel <bjorn@kernel.org>
Date: Wed, 16 Dec 2026 11:23:58 +0100

> From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> 
> xsk_buff_add_frag() passes xdp->data to virt_to_netmem(), but the
> address is in the UMEM vmap(). With CONFIG_DEBUG_VIRTUAL=y, the 9K
> receive case of drivers/net/xsk.py BUGs on E810 and X710 in netdev CI,
> without kernel changes or error injection.
> 
>  kernel BUG at arch/x86/mm/physaddr.c:28!
>  RIP: 0010:__phys_addr+0x3a/0x50
>  Call Trace:
>   <IRQ>
>   ice_clean_rx_irq_zc+0x16a/0xba0 [ice]
>   ice_napi_poll+0x2b3/0xfa0 [ice]
>   __napi_poll+0x2c/0x1e0
>   net_rx_action+0x122/0x2a0
> 
> Without the debug check, x86-64 gets the right address by accident. On
> other architectures, XDP helpers and the XDP_PASS copy can access
> unrelated memory.
> 
> Look up the pinned page in umem->pgs[] instead. Headroom can push the
> data onto the next page.
> 
> Frag consumers use the linear map of that page. Require lowmem, and
> for a frag spanning two pages, adjacent page addresses, which also
> covers KASAN tags. Multi-buffer pools check each fill entry, as any
> can become a frag. Other pools still get oversized frames as chains,
> so check their frags as they arrive.
> 
> Leave the DMA contiguity check alone. Tx and pools without
> multi-buffer only need DMA contiguity.
> 
> Multi-buffer pools now drop failing fill entries as invalid. On 32-bit
> HIGHMEM, such a pool can run out of buffers. In other pools, a failing
> frag splits the frame, and the rest arrives as a new packet, as with
> too many frags.
> 
> Fixes: 51205f841a49 ("xsk: make xsk_buff_add_frag() really add the frag via __xdp_buff_add_frag()")
> Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>

The tagged commit just moved the corresponding code from the drivers up
the stack to be honest, so they probably had already been broken.

Thanks,
Olek
