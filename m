Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134308;
	b=F8qN0yrs8rJ3UV9UezXHQPKlbbHpxqFok8koNGoTzn2H+JykPtKvwISn6evIEydJRNif
	 K4GyO9CcNmnE5vf8VBFxC5r6B8in0z2cVi4VsofrmwWQTWb5aOBjjG+4T3D3u+XJkixKU
	 wMkzSkAijAdawiPtRTH43UX207z+KMOOqMMMN2NyxcCsbCUk4cfBsvQaAkhsdtgzdtJQ0
	 Z8wNxQNoVG+1GDu1R+4aZCye+2iTJsq9KhPb+Gc7AFPDPcEKoih6RY8W4yqkhGpkEWTMG
	 jH8tZdZiLwua5Lj/mJ8/CEkF5i4XJbpDcx+XCCdmADzApcpvSCUUT1P53m+sCjT+tng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134308;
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
	bh=W238x+VGxunpwojFYFTZBsdPwS3FZF93XZAZmc4XYt8=;
	b=4DzEBf/Ufk6z+6ZSgAqQDbMkSmi8A1YVRVzdB31DHf2SeA3QjrjIChLVcPkN6wX0iDiF
	 bUjaud9K4Oe/UxlS7IMq5Y1v6JY3LM85n4Pr++NNlkXW4FqU+j6bANd38yhS7kqZH9wK+
	 Ka038sR7o25QI4h/sE6mANpCR6Yu8aU4lcC/CFvl0NfgILY7fdqcghKdkHucveIaz0A4A
	 dv+WQRoy/sOx1bUZIa4r9JYvv+HMMpCQaMXNxxS6IwwFB3ajbGKviRmAlgHZ0AF03y4nv
	 2lFWRJI4vyp37cQY0LaT68ZBxNFOfubaUDNC4Gd+5flQkiFHOJXfVGmX7gy9NOGlCQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TpF3sukc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA995606A31A;
	Tue,  1 Dec 2026 14:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA995606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TpF3sukc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796134308; x=1827670308;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=W238x+VGxunpwojFYFTZBsdPwS3FZF93XZAZmc4XYt8=;
  b=TpF3sukcXuGJLNQ3n4pVmJI+PpS2MogH14dXeurixG7ZN36kmHJ6WIyW
   Fe5Hxwpwro59kgKEiiLXzhO9I29pMAwEE4Lxdv3tW/pmxXJqItXdzLbPW
   OT/vIY4aq6wgXB39XChb/VMFMOFs6dvvrEUy1MkjsJP/FT+5prJiADuqX
   hubHw8Kbry+GsX/bB0KfhUpfTVhFw8NEWzYhmrIUwPFw/YxXI6lFdD0Hk
   vs1RCsqCyVqtmmUo2KqeQMDz3wz425qiI1bzi6V5AN9Lo7UxZVuuM0vz9
   sTZpLlfiUKi7dfCsNXmA5BS2STzJDRg+QhYIm6ePwxFNT4lvwYbdcBdQ8
   g==;
X-CSE-ConnectionGUID: Tp90FqqLTtGybO+z8aX6Qg==
X-CSE-MsgGUID: Sefrxx98T7iBM2shcVFr3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5014245"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5014245"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:11:47 -0800
X-CSE-ConnectionGUID: GRiO/qi8Tf6j8oxEgZEBMw==
X-CSE-MsgGUID: l8ngDSybSlypP0kU6/vJlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13115807"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:11:47 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 06:11:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 06:11:46 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.28) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 06:11:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=npRGi1k5ScJDVbtADVt9wWX2pJEVN49WoIePiQ0fEpzNiFsT+ScKpgJOpJIWHypL0IA3EPD2RK0neBD8r5hrLjwTW54tXB9+0gengQQJQ3DpDQ75e98OyItZoQPSY6kuqfVfobK0RNarX1Azz07o47raqcqd/I9WDkX0wtnj8L1N9WvHbjG2T6FcJbnONuRJGWQH+HG81Bw4uXMFjQc53FCdhh2SUkcRuI9lK4nW4NPxtY31TTHS6pHU1adJg7lbUdkkHPgbSSeB1pJBGxv5UAlBGiIjZifqEkpfrsB0rZDHOM/R59RtBlf1zubtvMQUiMs2tsOaAJkJZxHNQ9Nykg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W238x+VGxunpwojFYFTZBsdPwS3FZF93XZAZmc4XYt8=;
 b=oPbp/GcwHfZob2V4kTTu+g5D8qS9Esi3kRGIHtp+ugOKMoR1MJdUBG9isMQ8Q6OoFNWVlL/9jdJXPl7EpbvIp8CX2UiLyxCZIwTgodERF6VMooRvOjELPwlN8q0g7dY7YYt6dioSj3w9dAXxkinqCmNcEgUNH7qARyB+pJ+Z1D7MRXi3lnxsm+pP8e7kCT7PoEgfbA5E9Y+J1F1AI4xfvxAKnNZHIu9J0baj+nX8Yb3PgNzb2mpe+ckktnSP/viFp4sPxzQJLYYzOw/97NAxEZdggdMfAzJsqOXGM35MJR+isgYIIqaTn4nsp0W16HH6i3XD7QB2I8ninhYto6fXeA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by CYYPR11MB8432.namprd11.prod.outlook.com (2603:10b6:930:be::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 14:11:32 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 14:11:32 +0000
Message-ID: <70b2dc98-9cbb-4e40-881c-4026d9e44b0d@intel.com>
Date: Tue, 1 Dec 2026 15:08:56 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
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
 <20261130123737.125432-3-bjorn@kernel.org>
 <d260c8da-e0b4-438a-b77c-d3f2c0e01e3c@intel.com>
 <87mrqpzd8a.fsf@all.your.base.are.belong.to.us>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <87mrqpzd8a.fsf@all.your.base.are.belong.to.us>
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|CYYPR11MB8432:EE_
X-MS-Office365-Filtering-Correlation-Id: f9d70430-4f86-4ba8-1db0-08df4fb50043
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: 7jMIT3ocuYJnt99opaUt2pfVwcCsSLbtWXa53s3ImGunCJ+c9NTjUNpyTJxve01aZl1BWolLD2HC7BMoT8U6G+AFu08PdRtJVoS1Iqw4Qxq2HHkRmfImO57UI4HltLEfkTIVzab3mb5DbCp6w5BmAmqLumcvraD7La79Q/LQ548kDFpmQXN75+K+7e39zD485IxycrPb3g/G1L4nM6biMLY/mB9wka5A+0rhPdxNG4BboRIc8yI15oU+FZodvONPsoUEzVJaCd05BiMcP+kXn5z7XVFP/VQxQxMyG+uiCzCgR7RVdyDvSqNH99rCKNkU/pqMzl4eOLVNhXr/KknJMIlF4SdFP8AQzjvkKKYY70LSAGdlAPoIuGf5gpGQiFNqr4/ZVS1kdqY38fa8iVbz6+RKjXCEa2F3L762vMY/6fQsxEXbUOMOSN2Lt0ZWSLogm4ir50uPWDJrkhjvRibQn8TumO8AE8GL6Z4Tfi7US9ZoM6GcGum48CTPfUiIyPzp4cbv2WbpHh8wDeh7dHrv5/de0hcGdqNnrhO/mjJu905gsN78lBi5iBmU3IW1K3RYA2Eqn4uD7zEc7KsqfKqNIt1yHSI3am1gfmqvA915n9RK6qYd9SVfvWz0EsETsXj/jaYRGldCv0Zpj3GmUF745U9dA/kIEv876vWfGl+mpQ4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB8718.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a25ENGVHYzFlNDljUXg5RUY3UmJoYU04SmlWbXRSWHkzUngxdVVOVGVEbldC?=
 =?utf-8?B?SHJMZmNnOEFKZXhuTnhDajdzTUhyNXBKR1hRZDZYU29FRzF1Nk5RMm04K1Mr?=
 =?utf-8?B?Y2ZyYnEvU3MyY0NtSEo2MVgySnNsWlRXM1hMWktWRzVrK0o1S3RIK0hjaUFM?=
 =?utf-8?B?S0xHMy9YNGFkSzhqTzlXR1VheXE5UWVTRXJML2hpdUVSaDZxUWhNNTA2ZnNP?=
 =?utf-8?B?QU1oS0tXdTluNFdFdWl4LzJYbHZRemc1U3FRdllpSUNWa1VURmluRDZILzNu?=
 =?utf-8?B?QmdidmtVeUdYUVFYSCtQVjBZeXZLR1lpVnd6WHN5UE1iaC83eTBLYjlaM2M4?=
 =?utf-8?B?OTYvdmFVTDJEYkJKTkV4Z3YvaXo5QzRjSFQ0Zy9VcDFQSDZDaWd3WlljYitw?=
 =?utf-8?B?QWw2OWNjOXRtYVc2cmVMLzBFWXhNNTBwQUo5YjZ2emN6alRRZ3pHdzYyQVp3?=
 =?utf-8?B?M1pYWHlwcmFYaEJkeFE0MkxMQXlnREZIcmtaUDdRZ1kzSlVGZnNMc2g3TlJm?=
 =?utf-8?B?THFnVzJ5aVQ3SGJlTWF2L3pyVVlJYzkxbitHK2F6K0Z6YklaRjNZazgxdnVi?=
 =?utf-8?B?RWR2RlFYMmpoRWUrbHFnSjJKd0lWVFRvZUNmcEtVdkFKUGNTK29GdktKc21K?=
 =?utf-8?B?Y0RXYlo5V1YzQzZWM1k5Nm5hUkYxQjIzK0pmV2dBYjJTNkl5bkJ4MWpRRi9p?=
 =?utf-8?B?aW14MmhJMWd5ZWZPZjErb3dEWUhFTzZJNUhWWGtTYUJaT2FKaFlWTklWS3pn?=
 =?utf-8?B?OVBnNGVEd0pKaWFvRHQ3bGw4bnNubk9qVFBWNklEOVZabzBTYlNMYTBDWnNG?=
 =?utf-8?B?QnppUjhPWjEwMW5wektKRG5yWW9vVVNZYlVvWVNOcmhVS3JBUnJuVUtvVHJB?=
 =?utf-8?B?d3c2T2JQSktEQkNtK0RBZ0pQNUJiN1NxL1ZpblVWZEtITkdGQ1ZKUnZPd3Mr?=
 =?utf-8?B?ZEdCUG5OOU5RUlBuYTN4dTAzWjhnaVMyd09qYUpveDUwd1J4Y3FnelhFWTF1?=
 =?utf-8?B?ZnBzTVdTcVhtKzI4cmM0S3l1VXY2SCs2VFpoZ09lcW5Bb1N4MkY4cWVyaG9i?=
 =?utf-8?B?cHdMeitVVEVMbkhuVCtCbnY5WUptcTNGUkZ2bkNvbUhzZUlhUEFLM2tYUjVL?=
 =?utf-8?B?ek90NVF3TmwvOG1KNmdtUXBBRmlKQWlwWVNkemFqa2ZVTmN6aFJyZWI0SWxL?=
 =?utf-8?B?T1ZrRmVHbUZONTR4T3NPUjQ3d2pzM01zbUpxdzg2ZEQ4YTlucCtlaWZTVGpV?=
 =?utf-8?B?Y0Vma1JGS2lSMm1hZ1BwMGRHUHdGL2FodStDcEJnc24vNnFUMjdVV1BydXh5?=
 =?utf-8?B?SFh1Y1I0Q3dtL0Z0R01uNFJMbjFQMzI1OWIrYURvWmNDZ3pCa2tTdUF3QTJZ?=
 =?utf-8?B?UFBwOWJhSS9JZkxEQUZBVG5NRUJKV3ZEU2tNL0t1aVY4aVF1TXA4OFRZdXRr?=
 =?utf-8?B?dGhkei8waU9DUEZIOENDZDRhakZzTmZKV0l0N0QwN0w5N25CbXYySm5GU1Ey?=
 =?utf-8?B?OGtJYjdoRE1XWENta0xqZGl6amhYWWJiWi9Ja2VOcjh6T3NrTzhOUWJRdFIy?=
 =?utf-8?B?VHo5dnRjcncvNkJkRnV3OGlLL2VySVBuRzgzOE42T0FjS2cyTjR3eEpURll6?=
 =?utf-8?B?dTd0dnpPVE9DZS90ZnN3QlpBRGlyOTc5S2ZaUVk3SDRteHFXS1FYYXQ1bWE2?=
 =?utf-8?B?N1FBT1U4a0NnV1BGS056WTdlMmZTRS9hOVNJaUxRam0wMDdNbHA0b0ZRbzVw?=
 =?utf-8?B?cGZkTllnNE5GbkRFR2pEMDVxSks3VGd6aW1COVBzYmFUVFNINFRJUklTVDc1?=
 =?utf-8?B?dVJmeCtuRzllOXhwbHROSGxZL09jMExQWTI5MStvR0dyd3Z2OUpWUyt1YUpt?=
 =?utf-8?B?QXdSUjNsNTRSR29XYTJabWxUKzN6K21JSHR6UlBLSDMxVGE2YVVrSFhyOU11?=
 =?utf-8?B?S01kbWdDWjZiMzlkeGZ4QXE4K0x4YkRxWXo0OFJib2VMUDFWaUp6b2s1Z01N?=
 =?utf-8?B?WEFLNkkzdXFwaE1rVElmRG1kc2pkV1hCNlVkMkhPOTRXOU00cVdiNjNrbmRJ?=
 =?utf-8?B?QWZaUU55UjNHR1pNb0RZV3ZjVE5PQXRhQnR3SlZGV2EzMnRTMlA3WVFGWERD?=
 =?utf-8?B?OWpuZm9WY3ovMEdKSlFXT1dzOTQ5b2plL3V4L2tFbUpEdFVqUWpkSUFrNFB4?=
 =?utf-8?B?YTMrRmtncnNlWkxhbXZWVEV1bHNCNnkwRDdyQVI3dWFlYzc1SkZmQ2xWdSs1?=
 =?utf-8?B?OTJqODFxVTZQdnZkRVVDdVpYNUkzRFdwVHd6UXNKZGowckFlOVd0cmtRblVC?=
 =?utf-8?B?M0hLMEdEMW9FSjh2MGticlIrRDF4dTZjYVYyQ1UvM0phZGFnUnZkNEJqTElC?=
 =?utf-8?Q?yHPpAbEL1rIzJ2gY=3D?=
X-Exchange-RoutingPolicyChecked: Fc8C1TnLC/7erJEBpYhW54Ne8lw3SIs1P/rpdGYZPSY7l+v6b7PvAlM8sNJ8S/W14aOxzFgm2C8eM52IqFHNDcfTTFyVadHEkQaDNMhG5e/iLxMJIHzftZHx/N6WCJYU3Rb0YExaBulo8Osul694ln8Y+xq8MLU31EQNw6AudkTKbkXg5UT9sJabyr0+SQK7HBqnCZ9ZuxJLrMKHJ+Pf4qCshJfz5MWQ8IJQde9Pd2uDUjFkgbI+hg4smy+DQsls5rhFyBkMfHcnD9xNzncy/jJaZ1bUZuSo3udu07bt46GhYjv+qV6UdWWv/NW9HJdWg4e/I8fyejSs3DcsqFo0Ng==
X-MS-Exchange-CrossTenant-Network-Message-Id: f9d70430-4f86-4ba8-1db0-08df4fb50043
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:11:32.5793
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZECaXTPsjZUNyQC1Ot24WXQhYRN9DR3SoP+1X+CzTFLmgcsmPK0bMBV4Q/VNOL/sZH7GbojCu+kmdeyDNhstpNraeT5DtvSUyrikzIUcGQY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8432
X-OriginatorOrg: intel.com

From: Björn Töpel <bjorn@kernel.org>
Date: Tue, 01 Dec 2026 08:12:05 +0100

> Alexander Lobakin <aleksander.lobakin@intel.com> writes:
> 
>> From: Björn Töpel <bjorn@kernel.org>
>> Date: Mon, 30 Nov 2026 13:37:33 +0100
>>> diff --git a/net/core/xdp.c b/net/core/xdp.c
>>> index 1d679e8fd649..33a6740b411f 100644
>>> --- a/net/core/xdp.c
>>> +++ b/net/core/xdp.c
>>> @@ -738,33 +760,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
>>>   */
>>>  struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
>>>  {
>>> +	u32 size = xdp->data_end - xdp->data_hard_start;
>>>  	const struct xdp_rxq_info *rxq = xdp->rxq;
>>>  	u32 len = xdp->data_end - xdp->data_meta;
>>> -	u32 truesize = xdp->frame_sz;
>>>  	struct sk_buff *skb = NULL;
>>>  	struct page_pool *pp;
>>>  	int metalen;
>>> -	void *data;
>>>  
>>>  	if (!IS_ENABLED(CONFIG_PAGE_POOL))
>>>  		return NULL;
>>>  
>>>  	local_lock_nested_bh(&system_page_pool.bh_lock);
>>>  	pp = this_cpu_read(system_page_pool.pool);
>>> -	data = page_pool_dev_alloc_va(pp, &truesize);
>>> -	if (unlikely(!data))
>>> -		goto out;
>>>  
>>> -	skb = napi_build_skb(data, truesize);
>>> -	if (unlikely(!skb)) {
>>> -		page_pool_free_va(pp, data, true);
>>> +	skb = xdp_zc_alloc_head(pp, rxq->dev, size);
>>> +	if (unlikely(!skb))
>>>  		goto out;
>>> -	}
>>>  
>>>  	skb_mark_for_recycle(skb);
>>
>> I'd move this call to the bottom of xdp_zc_alloc_head() -- kmalloc'd
>> skbs shouldn't be marked for PP recycling.
> 
> Thanks for the acks, Olek!
> 
> I think we need to keep the mark here. A head from kmalloc can still
> carry pp frags from xdp_copy_frags_from_zc(). pp_recycle applies to
> those frags too, so marking only the pp head would make the kmalloc case
> bypass the pp release path.
> 
> The mark does not change how the head is freed. __alloc_skb() leaves
> head_frag clear, so skb_free_head() calls kfree() without checking
> pp_recycle.

Ack, I completely forgot about the frags =\

Thanks,
Olek
