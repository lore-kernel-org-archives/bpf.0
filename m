Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796296309;
	b=3i3MKuYcx7kdEFr2ttzOus+MSdHH/rDbwV9PFtEN4oPD3LNXmVcow+kAFb4tu2KDI+61
	 Ud6qaKRTqzjTEvf/4jEY2IjMNB1J7P+YxvdegscQkjiwRLmh1vGihDP4yPA7vuVbVJnmD
	 eqTM03Xmo0Arkb2/fdexTsOAgrLGFHfmKgOqQGbSKihpDWX9nww1YtJzu5VCPfZEwENDt
	 CCfEc9clRVnRF0MuR17pU7Ii8I9seXdGJ7Om7YtSZFLnTsIRi/xJ1NGUzaJLlgfbGHqII
	 5m/DteQWgjztJ7K5OnU2yx1XFx7RnVyVyrqTA6//nfDgbWe8C5rsteUvmv3Czzv1XDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296309;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=5xP22f5OBOvRBVWE4wgF5PPjJp+yfLXbwZiotXkw+0A=;
	b=x05X3wBXY39zNmcDIzPtpX4GCM7dDLT3CfUjtKf4wV7OUIkCqTQI1NMMkIgpqk/uSQjE
	 n31zPWegPFeX3Ni5H6mlsAE/XBv63sU3KnILyZs+5KE8nYIsdoDEfK+3dCae/Ljxtc7XZ
	 LZhIvEGU2PN9JVH75DD+vI4y4lQno4gJJ0SHrYxVBulnBNVlg6Hc/pkrJfo+qx287N0e8
	 OI+1j1HblPX47eWajkjZZELAY2YEkhKcoJyuEcaqyDaEKxQwE/mXgd0EvY3Q830iB99aC
	 OQlq8HFKcl9BR3pWsmiYHI/6H46T0W1LsxwAmQEBVlyhYIhMLTkUZ0O0b0cGa7txOMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VQ9UfOKm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194DC606A322;
	Thu,  3 Dec 2026 11:11:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VQ9UfOKm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796296309; x=1827832309;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=5xP22f5OBOvRBVWE4wgF5PPjJp+yfLXbwZiotXkw+0A=;
  b=VQ9UfOKmYJEBZZ93Ow7/nKv4WyxqMPv2UJ19RYnh07dT4yWeMUa2N+Wi
   77+c7E3+A/CzeUZtiT8DK2ixjsT/o9qUFhZEKaflb/xKyC0DJPDusgIcq
   KhdobQkb+Y9dYvZeRQ3YkacsGMvFqYdp+ZNQdtwMAy32SMy8ro1pd5q49
   0mdBdQ/r0GGeWusehkeMuPKc2bePjXJD/0USOxM40f4DxDKSiQufH7AuH
   eRRoivGmE4EwQ3afLBGcBNqKvT4KlUX99Dp0Lo2ssr4bte7FumNbxc1KM
   vdngqN/4i6u8VwzzZ+/ojeLD23U09lD1rYwj3W8QhO3Jra58cw23CuNr2
   w==;
X-CSE-ConnectionGUID: r8R9X2LiQm2x1BCsR1oYug==
X-CSE-MsgGUID: p86n1Ff4R4WE4ycOwrHtkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5133994"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5133994"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:11:49 -0800
X-CSE-ConnectionGUID: laxngPUxSWOJQgC+oq19/A==
X-CSE-MsgGUID: c39oC8o6SRiq7I71sX6k0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14053599"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:11:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:11:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 03:11:47 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.21) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:11:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s6FNyW1Ia5Jhg2OYtIluFOqooyKjcQl8kTEtcXxfloR99Y2smJKk3iGv7+frEbGWVfRM/Z15uIr+UX0OXi6yg1+q4XtBJZFMkru775DK6AvUFDBQVXizHdhvQxrcHuI7fnboZCFwi5K1E8JsiIwHD1813BGqFoUCpnmKICXm0QCVYneBvoX5a0yy3B6/O3J4ww69PUEjLoXkeBmQXHra2klvVLhKSeHckgxO7qzYWGlMMQNa6Ocsq3q4IaPsEzas+unPOz4DmJ5R188oOdgXVim4trUMT8BbycBxl0QS6fd9k5kqE9pOItjG1LzEVT5jt9xwt7ZJeYM6txRYUXFCkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5xP22f5OBOvRBVWE4wgF5PPjJp+yfLXbwZiotXkw+0A=;
 b=fYvlY3QqhGbjxTmF+Jl0iP5dK3GsyyG35x/tmOePNsIzgpYz5uA5tS1A/4sj4kD8J4tY/GBxf8qKAIDBrW8KpOtljaFdzg1nTl/9w8M2W9p62l4f2OqcW+kSYZec+qFsh+yA0FYGcxR/BhjB+BsdaPBjTEfjiPUl7gaF7kdBLBTbJHx0hXd7DjoedEvI8GMH7S5AR7u6sVIR9xCTk9kIAafMxlI7n/B1sSqKwHGMeFtlQoQ7/Kg/Rzss0GEsTosBfT+sTmOGMG+VaShXuo4/nhf5mlZ4IcTLafak9qjyUrFBTeI/JhIjsecHKDF2ZPIqO//g+oMnbTY3aQaEX1fptA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by IA1PR11MB7809.namprd11.prod.outlook.com
 (2603:10b6:208:3f2::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 11:11:39 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 11:11:39 +0000
Date: Thu, 3 Dec 2026 12:11:28 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Amaan Cheval <amaan.cheval@gmail.com>
CC: <netdev@vger.kernel.org>, <joshwash@google.com>, <hramamurthy@google.com>,
	<andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <ast@kernel.org>,
	<daniel@iogearbox.net>, <hawk@kernel.org>, <john.fastabend@gmail.com>,
	<sdf@fomichev.me>, <bpf@vger.kernel.org>, <willemb@google.com>,
	<jeroendb@google.com>, <pkaligineedi@google.com>, <nktgrg@google.com>,
	<jordanrhee@google.com>, <przemyslaw.kitszel@intel.com>,
	<debarghyak@google.com>, <treapking@google.com>
Subject: Re: [PATCH net 0/2] gve: fix XDP program and XSK pool removal after
 a config change
Message-ID: <axFOYGzs9ZII4aGs@boxer>
References: <20261203061215.487858-1-amaan.cheval@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203061215.487858-1-amaan.cheval@gmail.com>
X-ClientProxiedBy: DUZPR01CA0120.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bc::18) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|IA1PR11MB7809:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bea9dc8-2dc7-4feb-7b4c-08df512e342b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info: 0P8E3Ejl9sW689phodF5Q8fMoJe7MUW4u/768FTDPwvkwExZj4YEBuAZsmUGhkzXSGJasA8ySj/jP246Kx62wc1ztjRUN55Q6teZk3StpAZPkLliJkYXnDowAjSSVGdK4+agvPNZaQQlmcm7thHUU1IsCyBnFXYO58JrG0zfG0FOrRb+rAgT6Os+6tDS4z05lqN8+ZiSKFuu0GlG0wfgKpJvHxe93gr3a7h7MOBzoLLJIvnTQkQsvWTl4oOadP9IVR0YDcAuOLM7NHtGqQlZTVEq68jodjaV6R5X1ZfbvlKYeYbQKt4TG3rrr4zarVMrkitUoPJZez+TM9MyGnb/wu9V+3XvUlHYqwAOZtK5ATG/wlqkL6QpgNi46c+toRh0FGqa3WKukrda33Mm8n87e+xAT5J0+45QnYRVco1lmvGfzzfi5WzyM5tXAlJGSHWVwvJkQSX7viZ8Uj8RqmvzSg44QZFg6uZi+hapRcB6Pfd9eLUZkYKlXSqonpd1w7AlWZzWHo6tNfhNGU4enbg4jUqZvpu8wrqe0tVrcx9VJw1+gADFQe0gcTXo+OsFkgYQ3PrvGZa/0Ez9jPWfOTDcZB4y9zoia7z0ShAyi0hzkJZc1T+14+PSssx76KHa2SdX1Gl3wuzrSps3Ad1SCsQCcb5a8lwPQIYsSkF2gri2IOk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?J5if+J2fFB2RjEoptMpwS69XSWFT4Loowgvs9qP8j7ff3fhrDGFq6Dl0LZRo?=
 =?us-ascii?Q?8K29BHuq8f0iDppMz6w43IxzQh3vw4aaLARoHERYetUUgvo5O+VUg82R7381?=
 =?us-ascii?Q?Bho+RQHX+ofLeJAEypbrocnX3GrtzAqXrre3gQeaX7Ys87FBGhsF9dv/d/8f?=
 =?us-ascii?Q?qSYgRQDotG8fawFobuSZhtLNfxzCDbzFCol80cg3rQ37Jt34nZVUsqvR48Gs?=
 =?us-ascii?Q?Egq5hycqdrGewYP76/LmcRKjOozksrQ3BNfamzQJNm7EwVW0uRV35SCm2RMy?=
 =?us-ascii?Q?YJhu+ewSN0VMQSVscQ0/JPgeu7Kg+hFty5GdxxxjQadYh/aIvWXmGVOVZ6UF?=
 =?us-ascii?Q?y13Z72XaFiaYSa50x1+ZBDpupXYn0cXSfPxs5s8l8SGxxPkZ8odfORguIeSD?=
 =?us-ascii?Q?Y8El6+yq6gijv7u9BN+KRXY3kipJ2C8UX7avuIILFVhzE4j6m+yvruznR31F?=
 =?us-ascii?Q?J+QqSQxgl/ha1EHP0NvKObBLNoVY/1/Cc6MXIwaclwqVBO1VaRkcq+H19jwo?=
 =?us-ascii?Q?YW3H+oaNF4DqYCfovWOzHW/oU65U5DUWvJryg4ijD8JrRhibxR5JtQEgsRvo?=
 =?us-ascii?Q?ism14+xFlC9G+QTWWQmuD7JoWnN/ns/BwxvgtAxQRR2V/U+HDqWxyf7az7zU?=
 =?us-ascii?Q?Jbo4zCwpW9rF/627B21EZHMhu/j4MvDGvbJ+7aRkcFYT6UgYdp69iHjIvymp?=
 =?us-ascii?Q?fGDgx8VfdAlrs634tSPNztApEZTuaXJUNcJ+fxcr5dyyUCH2SrtBFf3NZbwU?=
 =?us-ascii?Q?IV9wXiI5ZiUkwvjK7fZjbYAAfRUTzWit2lA0NTxQHSzB1d/KfDItrqNILXAM?=
 =?us-ascii?Q?/JVA5gzOV3sCJaXloXykypQFK0LyrKKkmj+CTEpwArcnolNpM6kOlaVCYyM2?=
 =?us-ascii?Q?Kh+UV6zRsnwKy0Pmfat5hts0hBrVphyKKPWbHgolXeVUn38e3+UG3ZW5eba9?=
 =?us-ascii?Q?+N5+7+GNgRPUAhkwPqMrKICUHZuIeW4iJ4M+ZodTKrwXs+uxGhbxP0u582kC?=
 =?us-ascii?Q?LY/DQui/6gGL7AxC/rocCoekeacIpo4bszPQ8x/MY7mnI4U/0rY8eIAn1cWi?=
 =?us-ascii?Q?FQ436k2hhBm4G7PQ0mtwaLSm1dVPmwbeJkW6iOoEmLchgnKjdFeuzfrJipqk?=
 =?us-ascii?Q?I1By0OoiS/eDNTuvbnhxv0qpnIQLJrXkAgOzWvpB54gxDsNgjguI3edflYOw?=
 =?us-ascii?Q?cviTWq/D07SNqdeDyAecTOHl9kDG6qGQ8gAB7GnXatR/Xe10i3tE8u39Ci3g?=
 =?us-ascii?Q?XKcYihyAL3+DJlHmknzAEmF64rYHssBwsK2KRL05rvDk5MdifGWeBdlVpHAr?=
 =?us-ascii?Q?+no3FM6vTY94T5Pavhe5m+1G3EbI6cr5ntqep8RFyK2rOk0NEk787VSWzPsq?=
 =?us-ascii?Q?NiDtk2pUeEoDecTHBLb8b3nyfPsAsMnpBe/JIYbONQv2UjhugZZVGuDyIuII?=
 =?us-ascii?Q?BI7kwU8GeuCY2cSwcbiePIgmxFFaQayqe8/3j62rxn7tQYXrdmtzWSuIqRcb?=
 =?us-ascii?Q?YIiNaiaJMNbYvKGsYy0iLw5yLOIY2dWpZUy0+O26HzEjoo2RBWfJ+iyJ7QRb?=
 =?us-ascii?Q?ZcCFz9ytEm3k/InRwWLWJTrFdJX7BdUl7vlhCSUZHqM3C3DPkNBUoit7/pH3?=
 =?us-ascii?Q?oxLwj7DcNVD0hUepiK8I/CWobxJNzs7vUtAUEAU7ylqOnwaAnft1dvcveYw9?=
 =?us-ascii?Q?jyMoBJohp7n80loW1xyaZqnidMMtonruondb6SoANzJLtl/e7wRWQqRMn8NP?=
 =?us-ascii?Q?zt4Q7Qsaguj0hc+5vsd4XuY4QZf/66E=3D?=
X-Exchange-RoutingPolicyChecked: iMCdiP91ri1y2k/VwHb5lllUew7HMm5pBSDR4IqAP15BWQULsREk5yPMiSnabLf2eINSjlJ9UTxyjYGUd6Gxp/PpJ89dsRCu3aEIQEP7V3sFWN9N+ON+jMsCqbiiuOVWhi28e4TJ/GzbXYPGHMsqJt5kApvCTyz5a4WHbB1Fh4pul3KYoltRd5bsibjjlH/gH/oHWJTpsmNcLNSIbeF1MoESvlz9hMqKWHr9/Nzlp5Sn4C1OEqI+46F1F5RhQjvFbQTB+fOqmGrP7ggx6PsUKpY1cjAjfFhD7ngjsJJ36MRcMdpXL6KJYvo5yRc/ZmN7CfWDpFXi8PRHQS5BKx/9Ag==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bea9dc8-2dc7-4feb-7b4c-08df512e342b
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:11:39.6407
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NW3DkQHCSeBbIvcDPYsWnsZuWraN5TqJ/AER8RleYZ5JzCk6bkRjj1BfHs+CzH7/3syztdWweCe6Tl0VbTSvK+eqd8jsUFyYPWD5fo+xVUg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7809
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 11:42:13AM +0530, Amaan Cheval wrote:
> gve checks that the device configuration supports XDP on every ndo_bpf
> call, including the ones that remove a program or disable an AF_XDP
> zero-copy pool. Once the MTU has been raised past the XDP limit, removal
> is refused, which the core does not expect: netlink removal fails, and a
> bpf_link release leaves the program running in the driver.
> 
> Patch 1 runs the check only when a program is installed or a pool is
> enabled. The bug was reproduced and the
> fix tested on gVNIC in GQI-QPL mode (GCE n2-standard-4) on net and, as
> a backport, on Debian 13's 6.12.117, and in DQO-RDA mode
> (c3-standard-4) on net; reproduce.sh is at
> https://github.com/AmaanC/sticky-xdp
> The results on net were taken with both patches applied; patch 2 does
> not touch the removal paths. The 6.12.117 backport had patch 1 alone.
> 
> Patch 2 fixes a separate problem on the line patch 1 moves: the pool
> path passes an extack that is not valid for XDP_SETUP_XSK_POOL. It is
> latent with CONFIG_INIT_STACK_ALL_ZERO and was reproduced on a kernel
> built with CONFIG_INIT_STACK_ALL_PATTERN.
> 
> Other drivers avoid the first problem by running their checks only when
> a program is installed (mlx5, ice, veth), and by refusing an MTU change
> that an attached program cannot handle (those three, and i40e, ixgbe,
> igc). gve already refuses HW-GRO, header split and RX buffer size
> changes, and queue count changes that XDP cannot use, while a program is
> attached, but not an MTU change, and those guards do not cover a
> zero-copy pool that was enabled without a program: raising the queue
> counts then makes the pool disable fail in the same way. This series
> makes gve run its check only on install and pool enable, so that
> removal no longer depends on the configuration passing the XDP check.
> 
> Not changed by this series: gve still lets the MTU be raised past the
> XDP limit while a program is attached, and the GQI receive path runs
> the program only on frames that fit one buffer, so larger frames would
> reach the stack without it. That is a separate problem.
> 
> A removal can also still fail if gve cannot rebuild its queues in
> gve_adjust_config(), reached from gve_set_xdp(); that takes an
> allocation or device failure, not a configuration change, and is not
> addressed here.
> 
> Also not changed, both found by reading the code during review of this
> series and not reproduced:
> - gve_xsk_pool_disable() unmaps the pool before it stops the queue, so
>   a receive poll that is still running can use a pool whose device
>   pointer has been cleared. That needs a separate fix.
> - xp_assign_dev() and xp_disable_drv_zc() pass drivers an on-stack
>   struct netdev_bpf that is not zeroed, and idpf_xsk_pool_setup() also
>   reads extack from it. Zeroing it in the core would cover every
>   driver; patch 2 fixes gve on its own and does not depend on that.

Please let us go with core fix if you have identified such an issue
instead of addressing this on every vulnerable driver now...

> 
> Both were found with the help of an AI coding assistant, used
> interactively to read the driver and the XDP core, write the
> reproducers and run the tests; details are in each patch.
> 
> Amaan Cheval (2):
>   gve: do not verify the XDP configuration on program or pool removal
>   gve: do not pass extack to the XDP check on XSK pool setup
> 
>  drivers/net/ethernet/google/gve/gve_main.c | 23 ++++++++++++++++------
>  1 file changed, 17 insertions(+), 6 deletions(-)
> 
> 
> base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
> -- 
> 2.47.3
> 
> 
