Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057925;
	b=OnU8EHOBEA7UPGuS5Oo2zoLbRcbwVgd3R0MjkMPwi2C3Kr2DrfpGIbSUeVv52/tnTpiX
	 tky1kvIDH7Wsw71SE6s+TVY8LTVTJ4qtibyUN/txcNJh7ziVI0/TdxrNLTrJ6FIpjOApm
	 G/tJWRRvT5XOpTxP4PsxwdNwtjiO6YqOBoxZU972n2NbzqtX4c3UWf00kl9jxc6a+jllW
	 FW5zu1EayW22mYpyifsZ9kB8paaCF5LgogxLBemb4+QgNtGo01QcAbWPCJ7hy8GYPvvj2
	 3TdVhGM456eNs9AA2eS/aXtytahfV1Zd1RX12HTKSqnkF4LPsOW0u7YFCrKf9vqD2Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057925;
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
	bh=/wxN+WKI27dkmWoqgxRn6JWXlQk1pQlucDnZbuNcS1E=;
	b=E3gSajJ1Q60chhBW8PgBgpHim4A94wYQGRhoFvznukH9YnJODs0QhlzFwTo4aPmg81ly
	 60sq5N5ge0X4KuzULLWpLcMWwDn2yjteC7/yO3Fhd/0aP0BzpxVjJkgtbuEC+JaEGnNI5
	 vaJsCL0wSRCYmdrHdQsDgdDd+h4PbLxRQca+KKcG0ppnGZsue94ZCEkCZI/xaa5oSK69l
	 Ej0AQYxmsRec9UfEgsAyKFpbnzNf9GKumunbG2F/zw8fncfzgGRoowG+8yfaSWctxXPQ+
	 eoUupBKpThny8RTWqnQX4xZtlRYPFiTnJXl/lgjRZPvmuykWZ0hZoVBJAMlfkp5obhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KmXbLn3i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90670606A31C;
	Mon, 30 Nov 2026 16:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90670606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KmXbLn3i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796057925; x=1827593925;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=/wxN+WKI27dkmWoqgxRn6JWXlQk1pQlucDnZbuNcS1E=;
  b=KmXbLn3im4+WYymOnrURYgy4ypeESlmunle5Gr10DeHuLC4NuD3xqazD
   cXU22Etogn9PVxLrp/VpMN7um7DKeBYgTo90UtKlaCCB9wFGyMIWNA9MD
   EW6yoLtCheDW4L+DtOu/fNeVdL9qKG1p07OztOPJsfHGs80WOVRNwIjWH
   oTW5/fJw+AsdWMHrRYolLjSzSg3LX42NO1Ah/nxkvZ4d4YNxcqvNPFqLU
   xC9PurHbFEUM2J94bPgbMa1GauBwBWQgHCk7ffqHZS3l+qIof8CBkePSR
   xM7shxAqfX5nYK1Y2GhQZ/20lgSgM8snziCi4Qumc79asZ9TRcRJwXY/O
   w==;
X-CSE-ConnectionGUID: bZteJLWxSU6QZ9yxJ362gA==
X-CSE-MsgGUID: APtn7Kc9T5mOZvkjSNeIzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4812260"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4812260"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:58:44 -0800
X-CSE-ConnectionGUID: 2rOqTRT6RWOO4uz4OqnSyA==
X-CSE-MsgGUID: szw9PUk4Rce71+XFtuHjOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12876193"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:58:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:58:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:58:43 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:58:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cgAsPszjFCNAJwQEd4tf+PWd/POQvS4yRysGulRzcRdEJy7mXDlCvkVIdgsUbMZTT2rn6B1tRVYQMBHjMgcQDQr/Vncl5Lgj+zPKC8Je0mX+j500wbqklNlI+jzafbi0NFX9KpqvUVF6zYDLeF2O6ytzvhR/NS6a5Py8IpekgG25IRQzNT1l88mHl0LZaLxHWK5qAoHrtXq2lQWe1Jphs56i6Rf0BMy1kMqBa/Lvnd/mpeKR+YarUNGBOdoYi8mLJSzRYfN86tYJYL4y9obJOzNTfJJ79d4G2N8Y2Sf54/GozevJXfRBXY0c/UGdO7iI06XkLHyldp7dYI65jkZFGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/wxN+WKI27dkmWoqgxRn6JWXlQk1pQlucDnZbuNcS1E=;
 b=CHWxyRqJBTA8c2j7G/BEGKPNSVhEEXaLVuBC3IAVuF7SseReeCSK/5QWfBKaLNa3pRq6nim+U9SGJ2bvYZ4tP8dH5vxomP457eHuvGjkC174uRZhxpMCZd+o6tWzPTvFAzYvjU4VJFwSWhKiW0RtJ9th9BAqzGGa3AE61ADX/PKEad08I9J7Fjz0/PB7twLimZKLb+0x20f1jN+4Hm1UBX1HZWSwWjNCRLHZp4646KbPVnkvCUR8Zw7ZkJQ2MsDWgo4W7Iv4UsOBn6XZGs51Z6k9NfMu3R+nRwOr2o7M/hXw7frt321E2GrtUsxE1TWFBRynvZwKrdIJqE3GIEs4yw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by PH7PR11MB6354.namprd11.prod.outlook.com (2603:10b6:510:1fe::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 16:58:29 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:58:28 +0000
Message-ID: <bfef5114-2a39-45bb-b386-35f2a3b06de1@intel.com>
Date: Mon, 30 Nov 2026 17:56:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 3/4] intel: Copy the exact length of XSk packets to
 skbs
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
	<maciej.fijalkowski@intel.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
	<andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
	<netdev@vger.kernel.org>, <bpf@vger.kernel.org>, Simon Horman
	<horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
	<martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
	<emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Tony Nguyen
	<anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	<intel-wired-lan@lists.osuosl.org>, =?UTF-8?Q?Cl=C3=A9ment_Lecigne?=
	<clecigne@google.com>
References: <20261130123737.125432-1-bjorn@kernel.org>
 <20261130123737.125432-4-bjorn@kernel.org>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261130123737.125432-4-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To DS0PR11MB8718.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|PH7PR11MB6354:EE_
X-MS-Office365-Filtering-Correlation-Id: 8066ef9b-144f-4749-e90f-08df4f0327e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|366016|376014|1800799024|261022105027099003|261102123227099003|261026140227099003|4143699003|5023799004|261021130227099003|261022075727099003|56012099006|261021135927099003|261021123027099003|261022115727099003|261026135527099003|261022113327099003|261021121427099003|261021133027099003|261028144727099003|10067099003|261026130827099003|261026121527099003|11063799006|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: hc2dcV8QYUYxvClkwH3EM4Ea7EQ8A//YN5Pb4uc+lNWw6ydDho71ppOlY/m/7uEJNXBx9tEG+hVk4uiAUKFcYbkba0g0xfS5bcowo/QfyM09arZNdQYKLQWYbqSSVFEVb47p34Osry2Oi5gMhcIaB+SH4wQHk+JJz3bTiU6DJohWGKctJ7g2kX06IaOE2ImpmzeZC5F54waCi/LpULXjTNcBOdXn9daBmmXXCYfccyqiUNWwg6PDj5Am+Y088bpb73HUUTnI5wTMsCLbCvMhQRuNleeHeezbIds30TKiUENHFDOOrVKyGcJnz/23vpTc+9mflrkIe1+baBL6ICV9+mseL/gxzZaY9q6v7l4lkOA+Y8yA4r4ejrCfI8ejM6fj5ak3DmJE8vO+sY2K6ld3Y1poGspkhjPVGyOzyL+Kc22TtGNFcUaqp08LtB/BLhLrzJktfJv8Oj5m18ubvm2XssXI3zQLXLNWMW0mqDdOv0vSYgu0iCSjZT9xTtSyS+KqCmoLTAVe+IVv34y23/uUshjC/KM2/HoBp3mr42s/GhuJhLbRIJuDWkIzmYN9hcP5xHQ6cpNSYv4KJtPjmcq7TgMLGQ0LTv/Avxutmh1QfumIpWXH/DC9u/QXRuAQEhj3Lvi2ob6MLo/R+76CIcWWJZ87O3t39Gk0Sds/w/T5KR4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8718.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(366016)(376014)(1800799024)(261022105027099003)(261102123227099003)(261026140227099003)(4143699003)(5023799004)(261021130227099003)(261022075727099003)(56012099006)(261021135927099003)(261021123027099003)(261022115727099003)(261026135527099003)(261022113327099003)(261021121427099003)(261021133027099003)(261028144727099003)(10067099003)(261026130827099003)(261026121527099003)(11063799006)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckJPVXIzSm5JaVl1akF0Smlna0hGNU5VcmFJNUk5QlJZYjlweExzS2U5Zmh0?=
 =?utf-8?B?eWtDR0xwZlRza0VtUDBsODhsQ3VzUmVOQUZSeGoyWUVDdUEzK01qVXpaclcv?=
 =?utf-8?B?Y3V0UjNRcTFWLzg2N1UxR0lMS3hJRW5VTlZHTDBqcGFkQnAvTGhuTno0cUpt?=
 =?utf-8?B?TmdPTnppN3dkaDZTT2h6TENjNUlGNGtZKzJ0L0dHZmNQWUQ1SENhWS90V05q?=
 =?utf-8?B?TjZaSHQrV2syaE4xSHRHZ3d1ZG9pQTA0UkpCTDF3eXQwaXB4djBjM280VjRx?=
 =?utf-8?B?Tk9VS0E5akFWS2d3OVV2dlZBd2ZubkMyZTdMTHcybS9qZkprNVJZYmhwSy8z?=
 =?utf-8?B?aXlLTmFlWWxmSkdtQjRMYU44YndQcUNIZDZxWjZ1bVZZTlVUTFA5U0VtOG5k?=
 =?utf-8?B?R205dmVEZ3ZLOVgveU9pdXl5Slp5ODRBVkM5TnM1VHJLRGsrRWFkeHgxY2Iz?=
 =?utf-8?B?SldtMVc0aXpxcVUxb29iNnhIa3Z0K2NMR0dNd3lrNW1qaHNuVXlsRHQ5OXZv?=
 =?utf-8?B?eG53ODNReW0rK2VDbEhkTmxVdkRzTmJpQitDdzBaVjBPTWxXbGJhUUNzSmhX?=
 =?utf-8?B?bEg0SEszM3JGbGNGTVV1aForY3d3Y2VRZ3kvTzFkUTZJVEgvRmUyOWtZQWZT?=
 =?utf-8?B?TlV4QWQ5blNUZEcwMGNhVThoc2k4SUx6NzVXUHRzYTlubjFpb2xLTlBtMXE0?=
 =?utf-8?B?dGFOVWxuM2dnc1N6SXNDMFVzUXZCaTZxbEYyR3ZNZE9kOW50UnJLazdoOVhN?=
 =?utf-8?B?RWR0YXVGQlFuWE44MC9yQUNNaUMyNlREaGxOckVkb0FtYlMrOWFVNGJ1SzA1?=
 =?utf-8?B?TE5waEQwa3dGWGlzdzBsQko5eXpnaUVrcG5peWNOV1RTRHBuSytGNldJVCtj?=
 =?utf-8?B?Ymh1UUpOTkVhVUVKWmtPa3ZUZ09CTEFIUGpNVHgwQzRqV0VNTW1EaFdKSlFz?=
 =?utf-8?B?WHpETWlvSk1WZHQ5ckRuQlV4bTNwcmxjTFFFdWQ4VG1VbVRGWndSK2VUMldK?=
 =?utf-8?B?OU0xYmtNaXdqay9MNnkrS1BOejFBcXRvWkpPekUvb2htUzU5U1hNR3hQdnZR?=
 =?utf-8?B?VlZVT2ZxWVN0YXdTRytsKy8rdDV1dENUQ0VRNUtWajZpa0s4WkN4SG1JRldI?=
 =?utf-8?B?Z1NYYlBTMDVwMmZSK1pEckU0REdBbkpUTnN0MGNOQVg2Qmo1YXFpRUZJeFFH?=
 =?utf-8?B?QkRDd3VNYUtKanNIa3NBUE1Fb2xPZ2tzOEQ0eVZycGRYNmpyMVJ0clk5R0VF?=
 =?utf-8?B?RGVJQWp3cFBmbXcvdFphOTBSNEp5Vmp2ZnAvajN1SGlxcWdOM0hqSENFU1BX?=
 =?utf-8?B?UWExam01ejNCSkNZck5sTGgwTmNVUVVFMWtDenpxK3lFWXB2VkJiNFdRTGhW?=
 =?utf-8?B?M0NWa0V6eTVhTDZVN3lmVnoxZDdRNjhYUWhvMDBXS0JobS9MWmNXWnEzdUhk?=
 =?utf-8?B?c2ltcHdIdlJLOGN3NkJQNk1CSTdvS1BzN1gweGttVXd0QUE3QUNhcy9PL2RG?=
 =?utf-8?B?NjY5UGhsdENsT1UwZkpuTkFzSUhJTUhvenRGOGxyaHJ1UzlLMWFld0JUQ1E0?=
 =?utf-8?B?TmlidGFWTm9BbC9FbWxWK2pVdWd4Rm04TGtzVG1YZGdncGZJRkRMM3dSZ0pN?=
 =?utf-8?B?K3Q0V2s5T3lRdDRCNUs5Mng1M2p0N0VjL0Y4NnQ0bytZVWhpZnNDenNxMElM?=
 =?utf-8?B?bXNHdGdWdFQzaHFoRlR6clY2RmR3MWRWdUJ3RGNTcVkyS2ZhcDYxelpIaEhl?=
 =?utf-8?B?RlBEYW5HNTdzMjZhclFXa09LTU8rOEJ5cGlDRjZhWk9KQncxRlhGT2dWOXRC?=
 =?utf-8?B?UHNkSElUbWFxMjU2YmNwTVVLQ0Y4SzZqNnNVZnF1WGRyVEN2dmVPYi9LMG1z?=
 =?utf-8?B?STlMUFd4VFJZL05iaXJGMzhLTjFQWmEvam5SV1czS3kwemZtTlliUVNTQ0dG?=
 =?utf-8?B?THpUT3V6dTRwSldkYldtY2hqODB2ckkrY04rdlhxZGZYTCtIVEN0S0ZhcHo3?=
 =?utf-8?B?WW5mdnBVWHE4YThRQ3ZXWmJlcXRTZEEzMGRyeUc4S3hFUkh5STFERkM2bGFC?=
 =?utf-8?B?MXMzNkRqTmY1SlRSem1PVU9kYlB6RFNVMHVFd0JGTFI0Z3hwWDdWd2pjclow?=
 =?utf-8?B?ME9Jd0dJNmp3OFB2Ry9Ya3poT2swMi9mWTA2a2V4UHhtMW9XRDZOTTFGenZy?=
 =?utf-8?B?UWVNU1VVcWFocGptYlcvRWVaTXFJSXZPMWxJVEVGTkd3elNoekQ1bHJDMGwy?=
 =?utf-8?B?TnV3eVJQZVBsL1V0QUpEa0ZQdFJZZ2FYbEhKZTVkSm53dVBjSWYwTC9mT3Mx?=
 =?utf-8?B?NTAwT2JjV0d5VFJXWElrdmZGUjNNcldaMHFoRjhXcituUmRXbDJhOU56bWxI?=
 =?utf-8?Q?Q5D1fHrSKzJI/V1E=3D?=
X-Exchange-RoutingPolicyChecked: bnbKsBzJ8V4xo9KgB0glX3fiCq7XU/RBlkCq17u0oTpToCAlELDxyPLMQBFejIf0sLGCnC6HsMOUkGwlNP+WK0qa7Mbh74qhx4BhnJ3kY8knZB7PFTOczfV6/fbkAGOdPFbhqfUl3znjP2DfDEuhhKa9XrjU5jTYijCg2y99Ts++BvMG75NG64KkF82d4ULvEcZ4xeG1PFmprByczZmqtFHkK6AqwAIMv9MVKa0dciRncuVPUoj/kqGxxWXhCVILPXYymiA23AFcXdYBim/fCDCTqT0aqoujmshm0/fhJbI+GCaKlgYH7KDBDqm5JgQCogIYdlfbDhPAGwISp227ag==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8066ef9b-144f-4749-e90f-08df4f0327e5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:58:28.6835
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4wN4ASA4/Ig90rLUPcE6le0f0nkFb2Waa7JtK5bwpCmmEuycs3eMC3cRR79AcFaeQBPE+5M6phbOMJFTeGlX2dBn60HUHbl1SNhBQTK8lYg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6354
X-OriginatorOrg: intel.com

From: Björn Töpel <bjorn@kernel.org>
Date: Mon, 30 Nov 2026 13:37:34 +0100

> i40e, igb, igc and ixgbe copy an XSk zero-copy packet that the XDP
> program passes into a new skb, and round the length of the copy up to
> a multiple of 8 bytes. The copy then reads up to 7 bytes past the end
> of the data. When the data ends at the end of the last chunk of the
> UMEM, the read hits the guard page after the UMEM mapping and faults.
> 
> On i40e the device can already fill a single-buffer chunk to its end.
> The last patch of this series lets multi-buffer pools and
> bpf_xdp_adjust_tail() reach the end of a chunk on all four.
> 
> Copy the exact length.
> 
> Found by an AI code review agent in review of this series. Reproduced
> on igb in QEMU. An AF_XDP socket in zero copy with 4K chunks and only
> the last chunk of the UMEM in the FILL ring, and an XDP program that
> adds 4 bytes of metadata, grows the tail to the end of the chunk and
> passes the packet:
> 
>   BUG: unable to handle page fault for address: ffa0000001048000
>   RIP: 0010:memcpy+0xc/0x30
>    igb_clean_rx_irq_zc+0x8a7/0x1520
>    igb_poll+0x1039/0x4f50
> 
> With this patch the same test passes.
> 
> Fixes: 6dba29537c0f ("i40e: respect metadata on XSK Rx to skb")
> Fixes: f322a620be69 ("ixgbe: respect metadata on XSK Rx to skb")
> Fixes: f9e61d365baf ("igc: don't reserve excessive XDP_PACKET_HEADROOM on XSK Rx to skb")
> Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>

Thanks,
Olek
