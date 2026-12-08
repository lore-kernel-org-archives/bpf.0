Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796741901;
	b=OtoXifXmy9fGj1VibL7ek/JqJimWDAnMzeaOJzQju+w80T2r2/KIJ/9gUxAAfJdIr6qX
	 CXvbZn9xE0GYO7TvB1JJzUx4xBJwxgIWGhc1fUFlB1Ji+2kf1j+FTex+2RU7xyiQbjqH1
	 ROFVsqZW/qFSEnZGG0l8K1wrrbVMYKfAfg/Qhm4kYcX4gfy93QQcCjf9EASU8u8cSB0kh
	 MRYdeQEDGu3DJ2Lhgy2M9jizbr8E0b1DqvH8ugsCCD2tFZQD5QbXFMu7iZV79wgQowh7V
	 HwFgxyJ+UBU0QA4/i/houbesfb0VxEDUZ5JqeXpQLFiGsGRfG73IResNGHFQ6FbgwUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741901;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=mdHfnqZV4y+nCJVPcoRLpSZRpVc4eOpmuzhxy2DUXbg=;
	b=UfqCL3/kq3PQBNdAHkJkU2JkR3fiIzyxLCd89HfM5K+z44DllXrCAqA5y7IqgiZ/tHJ5
	 M9xkyn7IcnmKmmvvMYI3VABbCH5wx77GEij6QAsqxBlZvpF+2mP7KbceRaJFVdOwVmtxs
	 nnpvXumd4kH0C7yyRAWYbqLF4P48rwjMQG0eEVnvEEP2h05h0XryT7mLz5/Ala5HvijZs
	 J4jgK93MDeVDC+RKL3eHx4VGPDivxNoNYILHAQZ6liOQ35o1rhf5EDzd+Tzy8FcCiNHnD
	 h+B9SpL5kfn7/2fU7EI7wL7/LTb4V9jIzCSwpzjSBLSaUvYhlr6xbB2ftT/CUoVrsaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QK034gSW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77997606A32F;
	Tue,  8 Dec 2026 14:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77997606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QK034gSW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796741901; x=1828277901;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=mdHfnqZV4y+nCJVPcoRLpSZRpVc4eOpmuzhxy2DUXbg=;
  b=QK034gSWB+Bb4cR8jfY0jPrk/UD4/1xKsnR0xA3POv9QFHV3dqX7M0X9
   cdFhi0uwXwIDwBUe8HzIV7j+XsPF6untYHm0sBZw790lMyD1ECkoHz4V2
   jchP6Qy2S0hK+iXQ22TqseRdxlpAKgfiP0RIUhi3KAYgiF+QpNw+8c5ER
   VqXH1eAbkcA9YLYUZB0w9q5kHjEGSsEkOkrfd+CoUZv85oAxjXjoyJw0S
   bWVcMFTeEGMl8a7DSAUbSnoev8hDb9pyMq+9qY3u+z8XBBnsblsVQv/i6
   Tb4tfH91LZ7njqCgfxdaYykz7L//xVI6DryZ+e66t8jClOcxXZvNJfouF
   w==;
X-CSE-ConnectionGUID: s2RdgOSYSACYBMsveF2ABg==
X-CSE-MsgGUID: yqN4V8mNSEyFJZQcWxInEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5589767"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5589767"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:58:19 -0800
X-CSE-ConnectionGUID: LfMqGB7zS+yXnHrnVFJ5pQ==
X-CSE-MsgGUID: sR/RtQbXSDGIedUUCuOz4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14796472"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 06:58:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:58:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 06:58:18 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.40) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:58:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HFZ71LN6ohdaNB8japB3jhjZBXskiNvkyZPxbURXWILMUJoR1vtC8BAR4PTbmiTBLWRILduOJjWJUKjgyT20vovGCQUu2EU21bd7Vcvj4mxzPrWYZXULbankK6cVNGGnbdmh7TiWg1k/keBmKiDDvy1sE+IViZjlJKyBCI4PXVtpPrrm8K+yKBmJzXdQc3KXaW/IRrMjCPDvotb5V1/ernrS9ELMwcG7YLez8PoMnZrcjOxGH6S9wnM6bALrYRzukwGgn9CBzADSUauB+4sJl+khM2phK8FVJYuo4Pwqy3WYc4X7CayEdUzNhMRg6JbbMHKw7dHS8vi7IMUgtbsG+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mdHfnqZV4y+nCJVPcoRLpSZRpVc4eOpmuzhxy2DUXbg=;
 b=wMonGLEX1TD0+68YwmBuDm51VblJAoulaooVGALBgzkAtNH+NrDyDgCOYdkDtDCWazlT7Cr6phDASORutayhVxVeP2ilNoOJyVbbLGU9XCHTcMHLhOGSl99PUp2bMVbVPFkMFZ/2OADIxNoC+BNLSkxCIa+2xbKT7epGArHIMKC4PMlWWXe0N14AYnRsfgCvCYGKP0ze2iN+Ov9N9Oj0bRGHfRyP8LwltTUPsxQnuHkudkd8yEqXKr1lmN7gjBFJsV5mZcrK6DqOUoyvaGIyVD5+JaN5fk6H42GZ73KljxRfo/yyZ369JN5vEg6bCSpuZHGmI1Yhzbq6j9SjOItkFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SA1PR11MB8840.namprd11.prod.outlook.com (2603:10b6:806:469::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:58:12 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:58:12 +0000
Message-ID: <fd5a7211-7fe1-4556-b15c-ac310e476a5c@intel.com>
Date: Tue, 8 Dec 2026 15:58:06 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 00/10] ice: port missing i40e fixes
To: Petr Oros <poros@redhat.com>, <netdev@vger.kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Alexander Lobakin <aleksander.lobakin@intel.com>,
	"Alexei Starovoitov" <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, "Jesper Dangaard Brouer" <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Jesse Brandeburg
	<jbrandeb@kernel.org>, Stephen Hemminger <stephen@networkplumber.org>,
	<intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>,
	<bpf@vger.kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <20261207102028.1027184-1-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0315.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4ba::6) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SA1PR11MB8840:EE_
X-MS-Office365-Filtering-Correlation-Id: e7442f49-d9e5-458a-3e5c-08df553bae1f
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|261102123227099003|10067099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022115727099003|261021123027099003|261009223027099003|261021121427099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: +nFXfEDj+ctqB63WE1h9X4zemGGYZAnBnhRvE8uSXHhCgJEJ5Wkq+2gdtdqqg2zv1d+d554Up9ZNLqHepb5mS8QkqoNMj1oDoqWd9knqjZBsc0uMzq9JCaHqMz3R1K0Nti8/8Buff23gofCTyWVqJo70Msu3I0aTM5UwzkBRxnQayOKCUvnWA2pGKYUTXav7Lm8noc+dKI09Ih1fsTlvitNatTvKQxLqZCRN0Kw+lxdK58dgdVlBjadxMVikaK9fP6oDqUGrM+Viqsx7gDTYne/jKSW5+klIKEiTwNnRKmTT/2zYktMiK+flQL8cI/M6jUPQssNxNQL+N4hJ7CuHXyih7fTipysPi1dIretyb73ibWTYIeOygCyxylw44eFicbQZFI1W4XDGmGjbfN9j8DPfWmMHJYYm5j2kkO9l5n4e+ixxnrI/7hQYLWJqnqjp/BGKGd7Y/LYtWZyNIHtP5nWM/5c1Top04bM3wbe3sQ4O+9eE6ghe/ghTGz8JOiVDebdbzXWBmuJTUEX1g7cYcHqIe6/YGu2Y4speByjMWMxEZ7rFvNLtufmqHTRDkCv4IKjMjeNVEWvoFR9qWQI6k6190Uhdng8NNVTtBVAb59k=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022115727099003)(261021123027099003)(261009223027099003)(261021121427099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aDVESlJrM1pYL1pWZjQ3UGc3ek5BWkNBd0J6UnhuclFEQ1NHbFFjOXF4OXZT?=
 =?utf-8?B?QlJ5RG15dXRSVzcrWjY4V0hrbkUyMEpTVnhremwyaGg0dlBIcURUcVhtTnhx?=
 =?utf-8?B?UjJVUHlheVZBRXRMcDFMa1l6OURmSjBFSmhvdU83V2ZFWkpMSHU2eFk2TzZU?=
 =?utf-8?B?RzUrNTlFVWFLa0NaK2YvRDNGMzErLzh5QldMTFpyQnd5b1gzdFI0aFZaSUpB?=
 =?utf-8?B?Vmx1VjZDRWRxeW81c2lYNkVtekdGOXRlSHZOam9IOTdaZkhvbXVLa2hVRHpS?=
 =?utf-8?B?NnBKLzUwZXhteDJBdjRJMFNsUEU0UVRWZU4wMnlTdGRqRnNQaStRbGx6VzB6?=
 =?utf-8?B?eTV1VDRrY1RkWVJ1czlIZk5ZV3dCZXMrdERWWGpnMktleUtyQWMxR2RRTmE3?=
 =?utf-8?B?ZnhhMDdrMlNhWFFYNHRIQUFEWjFDdlVOOGdEK3NJZE80QzFXUVJJM1JxSzA1?=
 =?utf-8?B?VnBjajU2MUZ0ei80WFAxOVdYN1NMU0RsSUJENGh3Ry93TDkwME1pM21RZzh4?=
 =?utf-8?B?cW9id0pMdFFOdzU0MWdkVEFTQTR3c3A3bUxxN01BWlZyQ1dkbE5MY3l6SEs1?=
 =?utf-8?B?OFJlQmlTd3NWNmdTYnY0ZEI1TU9KYW9Qc0tPRWROczN6NGJ6bFE3T0J6QW1M?=
 =?utf-8?B?bHlWR2hIdGNraWpjdFNmRGMyNCtYaEFvN09Vamg2ZWo2TWwvTjlPdHhkeldF?=
 =?utf-8?B?bG5EWXdLZk5UdVJMd1NtUjFvU3FrOEo3U2pVckwrdU15UVBlSUFkS2hJQ1U1?=
 =?utf-8?B?VFBrRkw5V0ZxL0kwVlkzNU5ZODRXV0Q1L1BkMHQ0bGVYU2FjbVIvdlZodGND?=
 =?utf-8?B?UkpHU240aGxiTUEzSGdvOE5oTVFuVG5ibE1DR0Z4cm5qZzdtQkdnUkl0cjh4?=
 =?utf-8?B?OUJPcUJWM2xxZmFGU1FVSWRuQ1Z1TTdLeWYvU2R4akRYUit4RlNyWGc5NVBR?=
 =?utf-8?B?QStBdlR3SWlXK3NIVitGamlTZ2NNUldxV0xNN01INXZMVHBJZWFUOEZBTW13?=
 =?utf-8?B?V3J2YlRrSTAyL1QyZ1N3bitsZ2hObEk1YUlTOFpHbk1BSmxvYWx5TCtBeXVE?=
 =?utf-8?B?RzZYdlgyZ0g5TERlTXNSVVIvT3dRaDNVS2dpclMwMFRFaW94S29vVnJxdURZ?=
 =?utf-8?B?Q0lFbTVQQSt6V2s4aXlqUDFsOERTTEU1TFl2WTBqNnNRQkNjRG5IUG9OSjFz?=
 =?utf-8?B?Y2tRWW9qeTF3VFBTQ1pUbnZZdW9GdFVVY3Q4Q3RhcVU2TFhlamlZeU4rUm4r?=
 =?utf-8?B?bDlOSmRKUFIyYzdUbExVdklZQndtR3I5OUNZU3NyR3lUVGNnV0xFVWwyRlhv?=
 =?utf-8?B?KzRCTmZKanFwNkxVZW9yUVh6Z1NGeld5bkErRDJ4bmFYcDFQYjVjTW5YZHdz?=
 =?utf-8?B?RE0vblNDN3RhbUEzeit5WDFPR1ZGb2tWNWFqbGZwdGNFeDZhMVNjcFZySzhR?=
 =?utf-8?B?YzcyMm9Cdko2ZkgxLzM4eVVBNDQ1M0hNeUtzNTlxcW5LNmN3R2lJNjFaM1Y5?=
 =?utf-8?B?ekJHV2ZTUDBxYjB0d0dHUXJOU2liRFhZYlF1eitiM0lDbVJ5U1lvR2RrWENW?=
 =?utf-8?B?L0FFTXA1ZWJDd3JobjN6aHUvZlNWc3FFNXFxK0FMaWJ2TWtNTE8xcUtFQk1O?=
 =?utf-8?B?MXpmVmJNQ0ZkR251aUZKb1dkd0RRQUNSbkQwYmhrWUMwTzhDanRDc011U0ZY?=
 =?utf-8?B?VHc3ODN5QitmZGhGVzE1ZGF2L0ZWMklBbXBiMUFLeVVEMGdlbFBGck9nZ0wv?=
 =?utf-8?B?c2orb0dOMkR6VEh4bTVZWVhvaG03cDRjZHI5VmtKYWlqN0wra3UwL1M5UkpY?=
 =?utf-8?B?Q3Z6NVRkZ1JNbXhwRDc4N3hhK2QvM2RYOTNLelE1NEFQaEUzcmVqUUpWKzZv?=
 =?utf-8?B?SENieFJEMFM3ekxmeEhldE1VZTdtWGtGcjkybDlOMmlJWlNTT3RTdkJNdXhj?=
 =?utf-8?B?c0QwMWQ1R3g0ZnRmOUZhZkwxTjFkVVhIMm9QeFFQblRFTEtWOTF2RW9JSzRT?=
 =?utf-8?B?bjQyOXVKZVN6TE4zUi9ZVTRjV3NtNDFaaTdnOUZBajZsNzdKRUNDNE1uMVFq?=
 =?utf-8?B?ME9kNHBxSjdBMElpRjRBMGxQSzAwK0RhVHRpbENOV0JhWkNnbzFjVXdGVU1W?=
 =?utf-8?B?SzBrcXpNbkpwd0oyM3NRTHBvTmRCeE5HZmhnWlp3cTZYSWF1OElTMFA0cUFq?=
 =?utf-8?B?cWtLRnlVeHIrWHdMZWM5ZFNoS1lQdVJwR3VNaXZTTlNOcW1NTVNBbUsyYzBU?=
 =?utf-8?B?UGpIc1ZVOGVGa2NlWkZlRGJadHJkbDAyeTNmOUswSXhrNkJHRmNDbnNZNE9W?=
 =?utf-8?B?bXNaTllXQ1lXUFE2ZUhKVzJxb0kvMGRVVkxxZmJGQXhHMndsbnp5NW1RUmI3?=
 =?utf-8?Q?bHjUuFUO1gnv8rc0=3D?=
X-Exchange-RoutingPolicyChecked: nhWK8O/TOVLIxTMiC62X/b33Muz697+hNSOdNv4K9mHjh91V/AHc2013aE4cmTopgqfHOiKRtLONi2sRJGjtC/agv0lwixeLlHR4yaoLbIhvp1OreHfpkA1JaOl8iEYMHYkWtQ+iHZ41BdZURiOY8z+pB8YNmwiZqPD4ANFfvveciVlcZW6QEqYV8icvyCzljfbGrA+uDU4WQKDLTR/Kg4rO1yCPlqh2ryFllHbvT7qMXPjFZWkD4rNzTiXrxrtiE6TJr5ptGveLZTaGnCoFQnSBvW5k8+/L/evA2iJv7QYYOSP7K6SzLvjdWPcyX1gJ4C396VWZwb1s7tXHiG6dMw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e7442f49-d9e5-458a-3e5c-08df553bae1f
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:58:12.4491
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QEL1uD4yTOfMf1bHT/Wimh+JDiVmR2EYU5uX0Zzl16wXTqMXnrLGgGCTyEDWe6WoBQCPz55hCSbvLnn34V8RFU40PPBLzimhPPyreOWqAB8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8840
X-OriginatorOrg: intel.com

On 12/7/26 11:20 AM, Petr Oros wrote:
> This series fixes bugs in ice that have been fixed in i40e, some of them
> years ago, but are still present in ice. They were found by going
> through the i40e history and checking each fix against the current ice
> code.
> 
> Patches 3, 6 and 8 have no i40e counterpart. They showed up while
> verifying the ports and are kept in the series. Patch 3 was found while
> testing patch 2. With the IRQ unwind fixed the netdev still could not be
> opened again after the failed ndo_open, so patch 2 alone does not make
> that error path recoverable. Patch 6 was found while building a
> reproducer for the i40e MAC filter overflow fixes. Those are not part of
> this series, because a full switch table on E810 leaves no room for the
> promiscuous rule either. Patch 8 was found while checking the i40e PF
> reset fixes. It is an ice regression of the poll loop timeout check,
> which i40e does correctly.
> 
> Every patch was checked on E810 before and after the change. Patches 1,
> 4, 5 and 6 have plain reproducers, which show UDP tunnel offload lost
> after CORER, an always empty default XPS map, VF tx_dropped stuck at
> zero and multicast filters silently not programmed. Patches 2, 3, 8, 9
> and 10 need conditions the test box does not hit on its own (a failing
> request_irq, a hung PFR, a WoL capable port, counters past 2^32) and
> were verified with fault injection. Patch 7 was verified by filling the
> switch table, with debug prints for the failure analysis.
> 
> An LLM was used to go through the i40e history, to write the
> reproducers and fault injection hooks and to draft the patches and
> changelogs. All of it was reviewed, and every fix was tested on E810 as
> described above.
> 
> Resending directly to netdev. The series went through review on
> intel-wired-lan and collected tags, but was never picked up.
> 
> Changes since v1:
> - repost to netdev, rebased on net, no code change
> - patch 7 has a second Fixes tag, for the ice_vsi_sync_fltr() part
> - Reviewed-by and Tested-by tags collected in the patches
> - Assisted-by tags dropped, the process documentation no longer asks
>    for them
> 
> Link to v1:
> https://lore.kernel.org/all/20261002130752.2597259-1-poros@redhat.com/
> 
> Petr Oros (10):
>    ice: replay UDP tunnel ports after a core or global reset
>    ice: fix IRQ freeing in ice_vsi_req_irq_msix() error path
>    ice: stop the LAN Tx queues when ice_vsi_open() fails
>    ice: restore the default XPS map after a netdev TC change
>    ice: report VF tx_dropped with tx_errors instead of tx_discards
>    ice: keep adding MAC filters after one that already exists
>    ice: take the switch rule AQ error from the response descriptor
>    ice: detect a PF reset that does not complete
>    ice: program multicast magic wake before tearing down the main VSI
>    ice: fix unsigned stat widths
> 
>   drivers/net/ethernet/intel/ice/ice.h        |  8 ++---
>   drivers/net/ethernet/intel/ice/ice_common.c |  2 +-
>   drivers/net/ethernet/intel/ice/ice_lib.c    |  6 ++++
>   drivers/net/ethernet/intel/ice/ice_main.c   | 36 ++++++++++++++-------
>   drivers/net/ethernet/intel/ice/ice_sriov.c  |  2 +-
>   drivers/net/ethernet/intel/ice/ice_switch.c | 17 +++++++---
>   6 files changed, 49 insertions(+), 22 deletions(-)
> 
> 
> base-commit: 5a3d7fad06b5ea74280f6b14ad837f45d1f19d0f

thank you very much!
let us know if sashiko reports are strong enough to pursue next revision
or not

