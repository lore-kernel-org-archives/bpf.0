Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796397759;
	b=JdIk1A5rhLoR3lfJJQ50Ucv3tiPHN8UdYLtZTCBwsvvnUShCKrTYJUJsEX0jbRvK5JD1
	 HgE9PXHgktUH6NXXLf/KdXl5z5lpoF09wo+gnLBCPEwGFM8DqnIF/vZi6BZlTLq4foF9I
	 RaH6Bfzyhk+Q01ZHzTgJPho5YuE2vBdMwdBACuWMgqhib1yoeGB2YaYPNpl1Ud75mGwA/
	 81CfTwpuDhNWg2YssV2/2dTmGBU62/WifqDSHEstc4ZyyqnCoSOGaE4bvhMPsAGcNBg09
	 4aqBzyi/FSCis9qVblW9IljqkV60dbhE+IYHe8wzTzj0abW7nHPRoLXVxB/CsntYh0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397759;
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
	bh=SRyj6Byqyumi0LESxmfsSQcIao/R32kwS9SP/eXwFzo=;
	b=Zny4XIWUBJMFTJNUnctRZ/G3G7CZ7e8V9AsVjbAAF94GO5AXBmUWagnoF4RQrqAd5mq+
	 hVNebYsJObsOyn09NUAaGD9BegRFkHtcfVJqDkQJRkNJc6APnAsvgWXt9IV+lQCTveXWf
	 tSEZipEDAsEJoSv1VzKzr8dXt38DX6/MmjesFe9usgjzBn9OjT2HmMaI43MA/CsJV8z2U
	 CLr/ZoFe/CMxtzaCQspVMBaveVXiZOeK3QTkUZAI70XozIv95DbSOs9Lr9Q0NjFqA0ZsA
	 UhJHUVGs/zJvg0bBLjXFQ0oKTldCV1m6scrY9h27RhBviXUkxvYRNM2iplzRoioKW8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjh18Akc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7632D606A322;
	Fri,  4 Dec 2026 15:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7632D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mjh18Akc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796397757; x=1827933757;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=SRyj6Byqyumi0LESxmfsSQcIao/R32kwS9SP/eXwFzo=;
  b=mjh18Akcwd+MEGPUMjLw01tJDuCBvfwFkJa/7tgnweAbmlNN2OomYhLZ
   7+cXA3y3pWgoCW6HLwEjQsd1CGMc7vL3R3Q9mwsMm7THWXtcu+rT5ithe
   obeiIBv+ui2FWie5Bkk3Khe4QsWBhhE4gqhGMZG/6bsn9V8hgTpppIRl7
   cvCY82dALeYbo3++dWdnaLarii9Ba8zNRj/FDkAuac/Yd8T1W2GbqMWQz
   glzi3OUdFDFomDjACXOXBGEXn3vI3ggEXRcu4gMDQTLG8gTdBtFI0/g/L
   noYaoTBEDHSRqlPBt2OQRjX8Or8ODFqg9HbWfi5NyMjxBGqLzMfUly7HI
   g==;
X-CSE-ConnectionGUID: PY/Kbhv0TxKcCocU6ttVtA==
X-CSE-MsgGUID: tDhnn86mRTyLW3acuBtNEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5246334"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5246334"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 07:22:36 -0800
X-CSE-ConnectionGUID: aHN5B4WfTS2FAS4fqFH4/w==
X-CSE-MsgGUID: 0uORO9AbTIid3hNDjfOHNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14010231"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 07:22:35 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 07:22:34 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 07:22:34 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.40) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 07:22:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DWI7mOfgfywaOiVFoYC05wRhxl+eO2pfFOmz7r9Bzb/ud+ycAUdPH8urqWQVfczFQo9N8SND7LZUqFRnAls4w6+0CkMD7v0D6ddw7lOepDU1Du4kouo3uohQjGxygac8GbjwLJBvPNOqQePPaNXUpdJrgkQMr/z8aAHi/qcgi2wrGg3WjcE6aZhGFTdgPrEwhP9bDmrXn2lFHi4j2LdYN0OQWCLKUhghWWSZFuu+fgHeVFByQr1fdg3uqVyU5AHVRbb42OCeYIpad+QIUaSS0gfJOLTP/lna/WB0es3SWOH8WS4O8fWe5v7P8qzukVCkCSa1ADDlbuwMtX6jWOxD6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SRyj6Byqyumi0LESxmfsSQcIao/R32kwS9SP/eXwFzo=;
 b=dtkBXyc+d/LhbLpN0osRj9tUdFg4uNiWjAuck5NF4vJUjcR0yLaYTAWVd+JFykKUjdE37g4jrKVK4aXlMZeq66tVnnPOK8e182L6bC3qZhqNkqyT7udD/p1u8Ylp4uK/lkXJGbcxkxtd6g+tt2LlTJWbg7uQzjAJA2POz2qwl8kP+zw1MHkwzhMw6f+S85FEKSDUplzTfrNSPTPx0ujlrZ73H5XGKZynj6Lf+p8ajg8XIlAot4wt+1GS46YfpaVuiSK9CecANABW0dtnBSjnHFi8d85eWmZvhNgoe3Rq3mExfTV8whUYDEDyaX9PbvBtiX4TV2BCkIVZATNPWe2rjw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by PH7PR11MB8550.namprd11.prod.outlook.com
 (2603:10b6:510:30c::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 15:22:30 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 15:22:29 +0000
Date: Fri, 4 Dec 2026 16:22:12 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Frederick Lawler <fred@cloudflare.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexander
 Lobakin" <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
	<hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Michal Kubiak <michal.kubiak@intel.com>, "Jacob
 Keller" <jacob.e.keller@intel.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
	<kernel-team@cloudflare.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
Message-ID: <axLapClCVubkBxg4@boxer>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
X-ClientProxiedBy: TL0P290CA0009.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::6)
 To LV2PR11MB868673.namprd11.prod.outlook.com (2603:10b6:408:422::13)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|PH7PR11MB8550:EE_
X-MS-Office365-Filtering-Correlation-Id: febefd38-6d2a-4d90-33f1-08df521a6901
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|18002099003|11063799006|261009223027099003|22082099003|260925021311599003|260925022911599003|260925021911599003|56012099006|10067099003|261026140227099003|261102123227099003|261021121427099003|261022105027099003|261021135927099003|261028144727099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: CcgAujOdm+JmOv9HJlTxSTg4Pqp8VSK474/SfSwSUiIOiFIoLKYXs3O72W5IEm7iQQl+cPIBRdT2NiJjdKzWZy/IeNpwwsRLZ6esBEqSH8Nkd1OjEe7hU7tu/z3yOKKJz57WPBA/0Dw8Pern2wHB9HjlLugsB7Ml0vFpwEsqG3UdUDLuIueEZl28Yz+26aI8FBIhl22MM9asHTeVJhVAm+fngxc3nJows3lr3U3p6L5bXYHAut8n9DG+oLoMwdptFQ/zpBHcZkbkuXrHpsfQ7zi/3+arARwFtvmpdS4kB7ttahnn3AYzes3roBHlOx8Oow12wUjpK+W+7zXiWj3Ri0Njq23uWa3py4QpZmsyDIKMg+Yp/8fD7JJIWiKJyuI7jDv60n2vjjvcfL8sabbjiluufyFi93K7lkmv8GGH4V0Ey/M0cLjKY4vwEXL5Zq4VKcV0eGJbKBBnd3beoOlxtlsodhETPecLRIo5GEGcJ7/XijNRPrEdSkf59lrFY7uzLGa9JaTfeJW86wUdRRG1XuHBe5cU7Gicglh1kKfVQSjXSb4ud7dR7FKFYsYCL50MMgiWw5n0wSRqY7UVmXMRVAS39XCkWv1oxnQAcr4w9c8hFuQQG56WQenNpzXXgODpVDM+fol9mVP4jxpScyC0ipKH/Lgcc49oiksN6yGFLDA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(18002099003)(11063799006)(261009223027099003)(22082099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261028144727099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OjxPnnB15JU0SVPJtKvxIE3HJgOdH2l4ylfLcsSkFVqdo1Zp9CKENQAmGOXs?=
 =?us-ascii?Q?pbXeJDu4r65md+tKEwZvxWobipLnQ0osQQCYlMRxUxwpZV59ahpeT2kD6CtD?=
 =?us-ascii?Q?n5olrSmnUSIdITCH+Sznidguc9/4F8dCF976nsITiz6neqvYyia79vE8tnd/?=
 =?us-ascii?Q?07gCsL7uG/fE8Y1ZPsBNNgjkzJho51BKsdcyOCgPRx9eYDYFpWZPzKoAAHuP?=
 =?us-ascii?Q?dsivpBT2S9gMnIkZnsOsOcV3lUAM4x5MowSn7uiZgt3aqfAMRrzdn/dTor73?=
 =?us-ascii?Q?7Kwsr7UTyt+I7O6tQNc8T7b+1bVGJKd2nRLx8O4kfpSXJ0sevhbmWuHDquia?=
 =?us-ascii?Q?jypEqT2DxHEU+8ph+TQIN02xMa7tiMjVdmy0iV+2HhSvKG8Puz4yLoC3VbKI?=
 =?us-ascii?Q?U9yXdCuyASsD7c15OIz9VamrXWjHUyF7T7LXFqa5U9D7Fr0Aboj+gsOMJjbd?=
 =?us-ascii?Q?2tUwHX4/j5sum3gannTBmHDDOQaDWsLP2fu3dhCMj+o9lpy8ShH48G0oxx+V?=
 =?us-ascii?Q?su2eh5tTWlGY3qBfBGTzP+3JywsxOsYbJLTHtgQPPU/vv+6qKSZb4Nm/vZ8X?=
 =?us-ascii?Q?nz/RyB32H/hJgDh4zOkUQeri/YujwDqq5UvYPaXnbF5mo6io9z59leFXnUJ4?=
 =?us-ascii?Q?IuR9aJ8BumY2/rXJykGdW5jLWoJfIAIX4atzw4UtkLiGiyvMId6g3mcPdl/D?=
 =?us-ascii?Q?qD/qt70JVBG57+egaliK8h0yc5NG/4ajSmHdoUbwToXPqntWxMoOGzNGtqOu?=
 =?us-ascii?Q?VSi4WM6S7iLWraoWU4Gb5LtFGdG2tzYSpCt7HJued5ygpEx1mNFZGW0/8fYj?=
 =?us-ascii?Q?Q3G1FYl7SLqltT/JX/US1bsZeOptMgQqOBPWAwmPz81F/v5yF+oCzoR1kb2E?=
 =?us-ascii?Q?pWjxASW3uR06cAyJGM1XFtskIDxC3YmPXySTO3hb9a5cvHLCSuwxPbCpV46x?=
 =?us-ascii?Q?j74SGONAQR2KHZH2aLj6jFqAK4tBaASWc+Vc/3g2InHYZWLvKa5jlMXsPkJ2?=
 =?us-ascii?Q?byWd9IBM5+SXuOiXjb3PAMVOVgmKb0QE3QNU2xWkpzTLiskgsfPv/4vJ1jNF?=
 =?us-ascii?Q?RdD7ZICCJxnQ6ctDNYAgagfIk9j+IkOMrP99I1dLWKjAJv0vdUB3Yt86lNIt?=
 =?us-ascii?Q?Rl4ce/592UcE/PMU0+7O2tJZCw0bJ+eJ9LZeXOBTvt3vnrIL48OAN0LFZJKY?=
 =?us-ascii?Q?bhVMeRBh78AtCcVProbTijIyIDi9in957fwE7Wlph01ZF5KskN7Uzl6x4DZI?=
 =?us-ascii?Q?zWeu5YP7jmd53mjUZZNg6FVr/p7TLbFfWkkJhB7FWMMFF1RU0aFJn4vEDyug?=
 =?us-ascii?Q?8WzBqgUSMrMRHYHvJO7lja/pQSzJ9aYC64U9BPk18jDZic0SD/vBiYL4Eky/?=
 =?us-ascii?Q?R844BLFjWzU5xNGItz5adQL1rcxXCARbCLU28YTAf7LvepFPeYgynDf85S0H?=
 =?us-ascii?Q?ud7lf2x29NxzVvzVayxHCKrlTo0Abs0YhvTAKtt7yidNSLoMzeD1gjaPqYlK?=
 =?us-ascii?Q?+10D66VRlaSNZhuD9VNxinkZ/kN2+x7jGKtzx2Yyr+a/saRJORf1sV8VqzSr?=
 =?us-ascii?Q?GQ8WRgF4blFMXp6qnqkTf+TpGa6+4W/7SwNXbu69B6KZKJld1t1HDjBATmzl?=
 =?us-ascii?Q?xcNKeYUbgZJjooGKwfpFImg4GCtxVv4Fxak5bb13FGwh19w5XGOTve7NgcPd?=
 =?us-ascii?Q?x/ot5kjUd5zjM7LudkzJMRU0ob0yIx/88jV2qD/9VXFNcKx/iSXijgDYrayj?=
 =?us-ascii?Q?F8yrnr2h5sXZi/F/C1hgjSHEovUtVUU=3D?=
X-Exchange-RoutingPolicyChecked: JArYjEpkMX0KbntiS27R/SITLqro0PDyTwxYe2eNDqsuQlb3LJtJNvQuiw+BUlZcJmBpMx8xCbq1w+J+DXJSMvGtAUyprfIWuJvg2MPzatm7VQwlcrWA1S+/hDto4qX0eV8jjtBoQBQXp76DWI61jaCUfKQKrXEs/mczLo74Z9O2cmc0NfzZmD5GEpLEdrql+74ffaH4X1Dtf8w34NgbDzF7c6QIYu8TXurxtYTWqUlM/cN1yCSk+EJWh3otoeD+s3/NmFbMPWkgF1NEUdYUNkge7/T6d+smLmtZsRWi+CsWvCra1M3Q50LxNn7FHwsTdEeFNtLylr3eoAFcuH+QUQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: febefd38-6d2a-4d90-33f1-08df521a6901
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:22:29.5415
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o7fNKebAzzjxcR9zK09wz1NE8zOAxnVW+Blz96xrsVFFegKPzj+ErzKxu2JWVYUAs5BjsLRKBk83gtgGgeUr+7gbpxiCHxjWQnOuo6dsowE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8550
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 05:01:46PM -0600, Frederick Lawler wrote:
> In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> NULL when it cannot allocate an skb head. ICE currently clears
> xdp->data before checking for that failure, then passes the buffer to
> libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> find and recycle the page-pool buffer, so the NULL pointer can cause
> a page fault instead.
> 
> Leave xdp->data intact on the failure path so the helper can recycle
> the buffer; it clears the pointer afterward. On success, clear the
> pointer only after the skb has taken ownership of the buffer.
> 
> Observed on a real machine. Patch not yet tested on a real machine.

Hi Frederick,
what stopped you from testing?

Besides, nice finding!
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> 
> BUG: unable to handle page fault for address: ffc0e085fa000010
> PGD 0
> Oops: Oops: 0000 [#1] SMP NOPTI
> RIP: 0010:libeth_xdp_return_buff_slow+0x33/0x50 [libeth_xdp]
> Code: 53 48 89 fb f6 47 34 01 74 16 8b 47 30 48 8b 57 18 31 f6 48 8d bc 02 c0 fe ff ff e8 d7 fd ff ff 48 8b 3b e8 bf ed ff ff 31 d2 <48> 8b 78 10 48 89 c6 e8 61 fd ff ff 31 c0 48 89 03 5b e9 a1 3e 5b
> RSP: 0018:ff80ef514ccb7ba0 EFLAGS: 00010246
> RAX: ffc0e085fa000000 RBX: ff80ef514ccb7c20 RCX: 0000000000000000
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000080000000
> RBP: ff80ef514ccb7ca0 R08: 0000000000000246 R09: 0000000000000000
> R10: ffbe1c5fb6497e01 R11: 0000000000000003 R12: ff4ef6240d34a6a0
> R13: 0000000000000000 R14: ff4ef62bd9abe400 R15: 0000000000000536
> FS:  0000000000000000(0000) GS:ff4ef629f203f000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: ffc0e085fa000010 CR3: 00000034082dd004 CR4: 0000000000771ef0
> PKRU: 55555554
> Call Trace:
>  <TASK>
>  ice_napi_poll+0xd6f/0xf10 [ice]
>  __napi_poll+0xbf/0x200
>  bpf_trampoline_6442499332+0x79/0x123
>  __napi_poll+0x5/0x200
>  net_rx_action+0x325/0x7c0
>  handle_softirqs+0xd3/0x270
>  run_ksoftirqd+0x25/0x30
>  smpboot_thread_fn+0xf3/0x220
>  kthread+0xfd/0x240
>  ret_from_fork+0x12e/0x190
>  ret_from_fork_asm+0x1a/0x30
>  </TASK>
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Cc: stable@vger.kernel.org # 6.18+
> Signed-off-by: Frederick Lawler <fred@cloudflare.com>
> ---
>  drivers/net/ethernet/intel/ice/ice_txrx.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
> index 35a480a1e172..a4b7d772e21e 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx.c
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
> @@ -1041,7 +1041,6 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
>  
>  construct_skb:
>  		skb = xdp_build_skb_from_buff(&xdp->base);
> -		xdp->data = NULL;
>  
>  		/* exit if we failed to retrieve a buffer */
>  		if (!skb) {
> @@ -1050,6 +1049,8 @@ static int ice_clean_rx_irq(struct ice_rx_ring *rx_ring, int budget)
>  			continue;
>  		}
>  
> +		xdp->data = NULL;
> +
>  		vlan_tci = ice_get_vlan_tci(rx_desc);
>  
>  		/* probably a little skewed due to removing CRC */
> 
> ---
> base-commit: c1c39137dcc3134010566ff29a81c93124efa539
> change-id: 20261202-ice-xdp-fix-upstream-c1c25b0547bd
> 
> Best regards,
> -- 
> Frederick Lawler <fred@cloudflare.com>
> 
> 
