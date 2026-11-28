Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795899325;
	b=ylfmjMHCJllVBGFTaiBqKjnd8+jP4kXWVIBilulKFcs9zgTXFC0gWPrJqCI2/Jap4lMQ
	 two+ERe/20oYj9LXussTmaz+0z4dLskZRwN02HRtAyTk7gpTLylHwvP7We1oDGr+dnxpD
	 fXtwwb4oqYl2XZ8XRbDyBkNRxVvjv51tk9059A4bJ5dhbCIh/teHYxFElvxkjpEaQRfkg
	 WgSOBOC2RnnSWf9XAdm26Nq+8S9NWawFqV+SCBPYPYNLXdgs1QKYuoFw+JJFAOaytHAUS
	 yZxU5++ZQV1poAaeigTjzI/R2Ze484C2mKVlzXcuI5FsDTbaSei5XoNkJi2KrmYNP0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795899325;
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
	bh=5NxGHqxagxGROI7hUw2mzF5x55vQkJw5KTDrrnvrT4A=;
	b=by0jCNYwkpRnIJGZsLdlvbG5MKyKjghertkl15iFiVezPGXuMphgxS1U+RtsSL35GNUN
	 CnzR6Ip6PPBx7SgEk2RSw8O4DkwXHztvO6s/mnSePuN3Z5qWWSqkrH+l11yOLkKRbmsAu
	 EhnN9XYJ1XiEDx4O83p09RsJWObW2DMWMsWVfneyHR7h3KC/YR2Q0BU2pz1LQNKohhclx
	 Z5HF6QHw+mZ0+5l+5vVhpmv7BQYidVGID9lXaxmfU+30YApuhwZga0sl/O0uVhwRY21bm
	 PcV1DvLaqAMLPOt/q8RaBtrV33e8kIhecCMlztMIeQDxAeKHYdP5FEp1mccuuZhKDhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lmYakMgG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646DE606A32E;
	Sat, 28 Nov 2026 20:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lmYakMgG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795899324; x=1827435324;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=sQsrOgLE/6tEOmTZUHsuLFMnHBLFTtZcMPFbp3ttm1Y=;
  b=lmYakMgGE9udwCJI0wWr1wmT2mHvwt3IbZ3wRqZRGXeEwBgdiFh/+lwu
   fKWTk+n688rb7uWjndsK52ZuZA2RsYm1cZcqKpycotI5xx/zva/2mHsr1
   05CSDdEOVBGCxXNLj9Eg2UE/Xxn3ozLKrkhBKmuFYxKjKGJHfhJ6g5qlj
   P8+YAjmpotGxdGvveCxRp+eIRtUdskDjzZbn0cSoBJR0Qrt8nRjhOn71D
   mwcpikBXxZxn1DaC3swps6ZfE0N99bEpgmWQ0Tz7VW49ayVGUYWPfPUCu
   6fXcriuxvhWkeLkU2V1BxnXOtv7g20Wn47/kw1AbV728qtFvhhv6KXp7E
   g==;
X-CSE-ConnectionGUID: sCBWTutqS6elpiBWGxL3vA==
X-CSE-MsgGUID: weAXMpBERLmlRyBECRbfSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4765153"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4765153"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:55:23 -0800
X-CSE-ConnectionGUID: 5ECRh6VIREaWHKamsY90bQ==
X-CSE-MsgGUID: 2ocZjsJ8RDKT/cGWXd/Asg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="12401953"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:55:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:55:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 12:55:22 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.38) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:55:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M47QyFFJAM3hpYvlXSUDI33LE67NzpyMOmofYR2DM3KlIZFjIEbaoAAae/JZLqpulvbnx9tHw4rXAi770K96q11t1UdoRgcy/YEH3e9eLZCg2PRBbt1JxoHpE4tK6+MHZeTeHdJVKuhYaTTwp91tIcqSboWMCMc18gtWoWPSxxe6ZRaLSqcxmTBqxlFF9o9gUEiQZkLtB5WKO9YzYkLy/O0ZmUfxhDimWuUDXhsRVIy68YnT8LlPIdAeFMw9Jj9q4oVIyzv7w9ha/J+WPFY3vEokMgT4H9ndyAwYyFSqWsXRQtmDzL+sbmVaEbz4j6/e2ue24FJev7SiVN3xE59MNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5NxGHqxagxGROI7hUw2mzF5x55vQkJw5KTDrrnvrT4A=;
 b=rGq3kcgm4yfac4PI8W/EJgZYeOMhowu5wVnB0nQcNpaTfcaR4Gi0GCgz9Kp61uGtOegxs3F5Nd7Zlc/kDguDxZQpCUWJ7Nrej0CGokaTwDOv1x0jUMKPrPemI/K2/1416mjSxtowih3EUDqt+Yk7kZfXsQbuQ4S/Suo2nkExkDQCxCvYj9fRyGLhE+recJD9HtvYxueR2HPtMI3xvghpRoG2mwiO0VNQ87eJNuGRbi9g9qxrUlZcRMi+JKA21RNDNCMuwQ6AjNjqlqPeD9tbHuvC1r5qrsvCiB+dMplhl/3lIT7BIKRRADlfMs2FtmySLLiaDJskdxAenGmMNhp+RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 20:55:20 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 20:55:20 +0000
Message-ID: <455f4268-2808-4437-81dc-fb59dc94336b@intel.com>
Date: Sat, 28 Nov 2026 22:55:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3 2/2] igc: fix AF_XDP receive buffer size for 2K
 UMEM chunks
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
	"vedang.patel@intel.com" <vedang.patel@intel.com>, "jithu.joseph@intel.com"
	<jithu.joseph@intel.com>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, "andre.guedes@intel.com"
	<andre.guedes@intel.com>, "Dahan, AvigailX" <avigailx.dahan@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
References: <20261028083344.3047350-1-p@1g4.org>
 <20261028083344.3047350-3-p@1g4.org>
 <CH3PR11MB566895FDA70020EC1BC59BD531E56E2@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <CH3PR11MB566895FDA70020EC1BC59BD531E56E2@CH3PR11MB566895.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To MN2PR11MB4645.namprd11.prod.outlook.com
 (2603:10b6:208:269::20)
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
X-MS-Office365-Filtering-Correlation-Id: b473b1ca-91e1-49a2-cfe2-08df4d91ea09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: FwKB09AX6N3Oi1cY7qhTLqWAy0p/C00yMZN5tPEQxpuZqrr6fP4FVmgAvvHtX9ls/e/mcqv3aqpKQPL3veXIkFwutRYtoMVwc19OJAzxXaP5I75x4L5ZbiVjcxP3yV5U3O9U7NYiNVzqgFtg7uEIVpvhSkYlH/o3n8HmwYnG9/onn7yEQTRmqcL5GAhq16sE7yoDONt4AZafFmokBZAMVDs7n4T+sc7Wu96lx1KDSS92RxKcXQmeGHQDmMCTp8dUTqjz2T0pLfwo3Q473wYaeGLzCIbK7N83hoBoNN3EROF1BPmC/fq7kzUzfRodEkfvFwNAqSVbH4K4aH9X+yB6YOsK1HL6Lejl7WhErd69beXluR3Lo2BZIoTthYaPrO8Uy/p2CVossw1DtXEkPoxCE2LEJDxWcXtPH/RYFn+6UYu3PoefA59iiCWrl4llWXtYEKk6cujQp8L4NKse7hzmXgj4V7XMDpYd7w9/uTwIJgn6OwbH+DasWKdaX0+oDAJEejTnKAym4nm032Lnbr8Oj26mEhSOcXCRJ3EJuTAnMnLc2u47y0IjFFJZIuKoso4XsiOBzz+F5xpKYNHqct49L9RtEJsfGB+WXVJaYEczuXaaTJ9y4HAXtQDInNJr0qZRUqFGgqDmZATsb7aBlL3KN1t+fO53ICo6rB5vZO/VRK8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZnZvOHNYRTdMZis3RmkzUG5oRW9FV0ZSSHZjWFhtWVltV24xVnFub0swaWVP?=
 =?utf-8?B?Tk9ibmtrdUs4TWVyVmk1RzBNSjhWRWdIZjJOWHozQTQzNm9SM0R0c1lKa3Vi?=
 =?utf-8?B?NmIvMk5QVU1rWUpGMG5NUFlmQ1VZanZzVFAvWWpkbTBjN04xcTBaQlQyRnBo?=
 =?utf-8?B?KzUvWDhMamllaDJqcXNLWGp5QmZHNWIzUnVFeW5uUFpPenFWSHE2OHhReFQr?=
 =?utf-8?B?WkZoUS9ZeVlFeG1xSDRFUVc4SC82cENya1JHVXY3aUFuRjFmTHJhcVdvODN4?=
 =?utf-8?B?MXdHVDJMaklCQmVzbjZYOS9QbmZuTDFDa1hKbHRyNEZKTVBYVzFraTlVd3Qw?=
 =?utf-8?B?MU9LSkZ6RElJTGpZdlQrNUhKOXpTOEZsZHkrcVdjSnRTc01ldTZCbmdOb21i?=
 =?utf-8?B?STEzWitibVh6WEsrc2ZEUjh6TkpzT3pFOUxBRWtwWStiZTNKWDArRUI2b0RN?=
 =?utf-8?B?K0kwSG1qaTl2WUM4Zi9tZEZRcUNIcEhNbXJrR2Ewd1NYV2tZOXgvQndVYVl2?=
 =?utf-8?B?Wk9SY1o0Q2F3dHBERVVPaGFoUFJCMHlSdFVNU0p5NzZ5VHExSTRIUXc2L1pQ?=
 =?utf-8?B?b0pLZjAyTmg3Tkh2S1ZyWEFac0VqVE5PcDdDQjBHYWNBbWN6L3NrWEVQZXhP?=
 =?utf-8?B?U1M1blJDQ2RkSi83UHNBSFc1V1ltRm1LK25ZT2MwR3oxbUlEamZDb1dFWS9W?=
 =?utf-8?B?MVdaSE1wNnhqajE2L3NFK3NQdzhKa2FxekhuUjR5U2ZPcm9PamdpU2JuUmpz?=
 =?utf-8?B?OTN1cjlHaFVNd1YrRGluTWEwL0w5U1E3c1d0b0dFL3JaZFNzdndKMGJMOXJB?=
 =?utf-8?B?U25mazloRElZUk9MRHNzdnVqanAvZXdFM29KT1FVcmtMN1MwODBvdGV1cWNw?=
 =?utf-8?B?MUNJQitHTjFOS0JML0ZaeXNUbHJPeElEaGxMQk83S3lGVDZZWHlUNWpiQ2tv?=
 =?utf-8?B?aWdiN0FFQ2JLMVRpcVRrWHU5SFg4L3pXRXRLbXhxa1JjRHZ1UFd4eUpTUllq?=
 =?utf-8?B?WWFoOTU0a3dIQnB2Ym9VbWF0dHpWVkZ0VEJCQzliZVRZdW9nR01RYWg2dGo4?=
 =?utf-8?B?bElQcE80bG4wSDNXcXN6ckx4L1lvU3hjMnNJd3o2NmVHYjBpY254NGRQTGVm?=
 =?utf-8?B?ZDFaQzROaHdMb25RSE43SzZERXNlOUk0L1drb3FnOUVENHBqMmRmWVBvMWRv?=
 =?utf-8?B?Q1YvQmZvSURDemUvbk9aOTl6WUNxcW8wU05UaWl2M0ZYRGVoTVp3OHo0RDJQ?=
 =?utf-8?B?M01pNnBQdDdRa3pKclBENFBDNW5hSXpPeUJTd203T2ZUL2QvY1ArNUxwUngv?=
 =?utf-8?B?MVRtbkMyOTdmVytMcmJiZWJ1WUIxbERmb2tub2xMRjhsaElWdTJ0aFRLWVdD?=
 =?utf-8?B?V1lYejdQb0FVNUlVbzFRM0RUUVNhZ3BDTytpU0RLYVI1WDlTM0lKSmg0aFcz?=
 =?utf-8?B?bXN6RCs4bDhCVFlsQVF5cjVNSytBbFdFRmhTN3ZsNWRWa2pjekxLdXJLcTVQ?=
 =?utf-8?B?YnhEZGxBb0xSRVB2SDRYSlVKV2k0MzhRdjZORi85TFR6VU1YblhnazJwZnU5?=
 =?utf-8?B?bnR4Qi9mTG1tdDBTaUc2amJPeUJwcEhnZ3NPQU14cEUrbmp1ME0rVGhGUloy?=
 =?utf-8?B?NjdPL3VBMU5VS0N4OElWRmpKczdlaWd6KytRbmtTdlNyUXJUV1h1VG96M3No?=
 =?utf-8?B?bGtvRTdpZEdRck1jNU5ONENOdWJvSWNDdVBLdUhqbkp2THBYKzlXU1BGVXM0?=
 =?utf-8?B?KzM2ZkVzaFhrTCtmcDA2MGhLdmZlSWE4OGozaUl4MHdGeUZmNmlhUUZMT1RD?=
 =?utf-8?B?TlpOUE5rSlV4UnFDVUxOUlNHenRpdjNkelBSMTQ3L0tWQmpvaVgyOUNzckhV?=
 =?utf-8?B?V3RNamkrbTROdndDSm9lNkpaZjlOSEdwRjh1NW5HenRCVTJ1Yzl3RUdyN0Qr?=
 =?utf-8?B?c0pXeXMyNVVJeEhjRnZERXdtR2xzR1BFM3lkMnZaT00xb2JCcGZjSVFpL2Vs?=
 =?utf-8?B?eElZSGgvWlRvMEEweS9KcXhMbnJpeDdxZi9ZSDJqK2VlblBIcXBoeUh0dnBC?=
 =?utf-8?B?dThiS1N4TG1rUUJ2bDZ5NVMrSi93R1prVVE1WVJ1WkViZnlPR0pxaHdlTi9U?=
 =?utf-8?B?bDJub3dwVlVNRXVkMXpFZE1BZzZDQ2EzN3Q5VDFQUVR3a3ZCT2tIR2ZtQklu?=
 =?utf-8?B?QmlsMktKeXc0aFVKOXowTlZCejVpcnY5V2liSzJ4Q0w0UzllMnNmM3hjSEtY?=
 =?utf-8?B?Tzg0eVlzWDlBOWt3bllOemdXU0xWVFByTXg1dXhtc2N4VHB6Q1lwRXNHMXgz?=
 =?utf-8?B?bXpBSC9GSEpUQ0Jpc0JiQ0treWxLaDZLSXpSTmhEeFFIR1JYQjlKdz09?=
X-Exchange-RoutingPolicyChecked: NpYChGozn54xEWgcMhHa75cdnxRHiJ9K1qoqkDDTNEnTTRWkfA0O5PW+Z2YnmHW6hlrUF2xlztbKv5g/ozm//pkq8atjAXgHngemI9at8WlYXONmfSjE5AAm4p/13jWbva+wcgSraj9Hqslot5x+psWmnatCvl/G9UKfszOHNGuNVxDo5idZcJIyjSv2Vasd8RSQJrMGYfAey046MNsMXXDDnhGWpgpCM7EBwsSpB9gGbJfQ/nnBwmmrRlZfZmv/C6gQsK1muPS6CaJuiogOKWTbCkfzX+SwUgSkPKAhfzIfjDQUVx5IgYnMFooZzXGiuAz1yYnh2WLK1Tf8r1iSwQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b473b1ca-91e1-49a2-cfe2-08df4d91ea09
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:55:20.3365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rfZgokNzXyxVnD9rr+y77NHFFXMqEMXwit8J+YqqK3e83aGck643o3Ra9VzOD6oT7kG0d+rPKvg9kk2/xSGMt/fb9VZpD2exOl4Ccb7lh0s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
X-OriginatorOrg: intel.com



On 29/10/2026 10:09, Loktionov, Aleksandr wrote:
> 
> 
>> -----Original Message-----
>> From: Paul Moses <p@1g4.org>
>> Sent: Wednesday, October 28, 2026 9:35 AM
>> To: intel-wired-lan@lists.osuosl.org
>> Cc: netdev@vger.kernel.org; Nguyen, Anthony L
>> <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
>> <przemyslaw.kitszel@intel.com>; andrew+netdev@lunn.ch;
>> davem@davemloft.net; edumazet@kernel.org; kuba@kernel.org;
>> pabeni@redhat.com; ast@kernel.org; daniel@iogearbox.net;
>> hawk@kernel.org; john.fastabend@gmail.com; sdf@fomichev.me;
>> vedang.patel@intel.com; jithu.joseph@intel.com; Fijalkowski, Maciej
>> <maciej.fijalkowski@intel.com>; andre.guedes@intel.com; Loktionov,
>> Aleksandr <aleksandr.loktionov@intel.com>; Dahan, AvigailX
>> <avigailx.dahan@intel.com>; linux-kernel@vger.kernel.org;
>> bpf@vger.kernel.org; stable@vger.kernel.org
>> Subject: [PATCH net v3 2/2] igc: fix AF_XDP receive buffer size for 2K
>> UMEM chunks
>>
> nit: Perhaps use "2 KiB" instead of "2K" here, as the latter does not
> specify the unit.
> 
>> From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
>>
>> SRRCTL.BSIZEPKT has a granularity of 1 KiB. With a 2 KiB UMEM chunk and
>> the default XDP headroom, xsk_pool_get_rx_frame_size() returns 1792.
>> Programming this value truncates the hardware receive buffer size to 1
>> KiB, even though an MTU-sized frame fits in the usable UMEM area.
>>
>> XDP on igc is limited to MTU 1500, so configure a 2 KiB receive buffer
>> for XSK rings. Limit RLPML to the maximum supported Ethernet frame size
>> while XDP is attached, regardless of PAGE_SIZE, to avoid oversized
>> frames spanning descriptors or exceeding the usable UMEM space.
>>
>> RLPML is currently programmed from igc_set_rx_mode(), which can run
>> without RTNL, for example on an IPv6 multicast join, and could then use
>> a stale XDP state. RLPML does not depend on the address lists.
>> Program it from igc_setup_rctl() instead, next to RCTL.LPE, and from
>> igc_xdp_set_prog() while the rings are disabled. This avoids
>> netif_addr_lock_bh() usage.
>>
>> Validate that the XSK frame size accommodates a maximum-size frame with
>> two VLAN tags, FCS and the optional inline RX timestamp. Check against
>> the maximum supported XDP MTU, rather than the current MTU, which can
>> change after the socket is bound.
>>
>> Fixes: fc9df2a0b520 ("igc: Enable RX via AF_XDP zero-copy")
>> Signed-off-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
>> Signed-off-by: Paul Moses <p@1g4.org>
>> ---
>>   drivers/net/ethernet/intel/igc/igc.h      |  1 +
>>   drivers/net/ethernet/intel/igc/igc_main.c | 33 +++++++++++++++++------
>> drivers/net/ethernet/intel/igc/igc_xdp.c  | 11 +++++---
>>   3 files changed, 33 insertions(+), 12 deletions(-)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc.h
>> b/drivers/net/ethernet/intel/igc/igc.h
>> index 17f213cc9..ad1062f85 100644
>> --- a/drivers/net/ethernet/intel/igc/igc.h
>> +++ b/drivers/net/ethernet/intel/igc/igc.h
>> @@ -765,6 +765,7 @@ static inline s32 igc_read_phy_reg(struct igc_hw
>> *hw, u32 offset, u16 *data)
>>   	return -EOPNOTSUPP;
>>   }
>>
>> +void igc_set_rlpml(struct igc_adapter *adapter);
>>   void igc_reinit_locked(struct igc_adapter *);  struct igc_nfc_rule
>> *igc_get_nfc_rule(struct igc_adapter *adapter,
>>   				      u32 location);
>> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c
>> b/drivers/net/ethernet/intel/igc/igc_main.c
>> index 41b293dc1..6b418dc71 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_main.c
>> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
>> @@ -674,8 +674,11 @@ static void igc_configure_rx_ring(struct
>> igc_adapter *adapter,
>>   	ring->next_to_clean = 0;
>>   	ring->next_to_use = 0;
>>
> 
> Also, below:
> 
>> +	/* igc's XDP limits MTU to 1500; all XSK RX buffers can use 2kb;
>> +	 * RLPML limits the receive length to fit after UMEM headroom.
>> +	 */
> 
> "2kb" normally means 2 kilobits, whereas the buffer size here is
> 2048 bytes. I suggest using "2 KiB" consistently in the subject,
> commit message, and comments.
> 
> ...
> 
> Also, below:
> 
>> +	/* igc's XDP currently does not support jumbo frames. Limit the
>> +	 * accepted packet size regardless of PAGE_SIZE so it fits in a
>> 2kb
>> +	 * XSK chunk.
>> +	 */
>> +	if (igc_xdp_is_enabled(adapter))
>> +		rlpml = ETH_FRAME_LEN + VLAN_HLEN * 2 + ETH_FCS_LEN;
>> +
>> +	wr32(IGC_RLPML, rlpml);
>> +}
>> +
> 
> 
> Otherwise, looks fine for me
> Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
