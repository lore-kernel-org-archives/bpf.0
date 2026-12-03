Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796307142;
	b=JPHVLkjoPWCMU3MjljqqPj0Sqj3qWKo75XkFi1zLKHS95oTQVWmf+wSupTdYbblCx75l
	 MXMKeMZTUPKkS69+gi673dV+dMuHQZ/etbTG4z0Tb40MSZP5nQzMUbFBk2TmyizOptGsx
	 /0Kt02oJluSZLPyLtnLqIcUNrebqV3udeNB3lTMvX8nsTU8XoozFIlQ1+MfOGWmk5hGGe
	 QFsPqnjh8vyeO/eJZeDHo+yPJMwkrCVOWzCMjZKnzdmkuzK6Zp1IJ9hP/01ERh8LDgpuS
	 2WQgiV9/z6KZnkok8q+Xn7+crpCjSe2NAuHNQhq3v4uSicxG6ViyCOWH8kXX+dhtJbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307142;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=zgOjSWdqLPXn/Sai1wbSNIPXTx29UFdVFMHA3pS2yFI=;
	b=KYCSHCRZW6KE3CtRANOr19GeJEgWPhr/ti/pwSAm/tHNg41yfw7FT0vu6PgIUtRxVbT7
	 gfR4WIFylVUny5omPtJDCQw9x2GSukOS15OB/8TzLdhudXOP7ZBREBwY/dG9sRaFAo8sG
	 LZPaQuBd1AQU2KvOpHVTe0a76PiHk5cvCWRbxaec24XFHhH2JZHM9MlG8GfbonyyKL11E
	 fE7f0xiWC0GRKyTb2n3r1XjAB4ZareH110bYdegQR/D15C/K+osTzeFZnNxb50r3+dwfu
	 w7X5eCzWdLDuVYqfaAD9ICkXFrReeTIBVUg1tYz13EHrAhic4i1c3p7VC+8fFv5Zbeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SEQCfTmz;
	arc=fail smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57E1606A322;
	Thu,  3 Dec 2026 14:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SEQCfTmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796307142; x=1827843142;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=zgOjSWdqLPXn/Sai1wbSNIPXTx29UFdVFMHA3pS2yFI=;
  b=SEQCfTmzbkvDUOsRwJvlOj/tLnjC7x0J+IxbW+GfJ3VH4k1hKQRE+A+8
   30VMVbkz+GDW7UxjaLS0UkvsA1HBVOxDYrIsg6SnbTbeTuD51aglhO1sq
   FpQn8K1FJE+IHSeyZ6pyv1ZBkqPNwrFT+9fwqVZyV3m7moxdpQCD+LyWM
   kVBrx/1MNRvNkWGxSPGWi3ozVMt7/ZB0HBXbYEHKnt5QVcfM7sgsWMOAM
   uR4LUCe/HsBO80BXVWeV5FGs6P4maj98z7kiMRFX+hmx6hD7F/II+cEzo
   EZdrA2I6H5dblH5phI/GnrNxn0JPigfc47wS9wFEyY2cjVIA0MbZIenLj
   A==;
X-CSE-ConnectionGUID: 6SdPvWxjRDeschagyyKv/Q==
X-CSE-MsgGUID: Mesw5GlzQvCmRqUdiz9WxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5278829"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5278829"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:07:34 -0800
X-CSE-ConnectionGUID: pQgHBTJzSiWVaijCje+hGQ==
X-CSE-MsgGUID: 7+ki3SabSZKTSeruZJu2iA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14085175"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:07:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:07:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 06:07:28 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.46)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 06:07:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O4SLyByU5Io0/30K2I5PU0kTIxuZ4CEyZgPaSczVFh74TW1FeDB6o/1n8wDUsJh9jOjRkAgIml4sPswBFOO9GHaoPfEEkTHWojpFuEkNbKpbTf2px584ptvMJ5+AYngx9bMnt5JOs9dKgrAfK2KoGIdN2/7TxJFA0NdtwFHMbLOUMvM/qygLGALXfz6xJa66TxesiI81ZjcB35d1kVgEI46qYaK3wE+5jn9cL+nCTgHVdmyrgH8EKljj5y2BaHtTBYVHAC8RIl5OLM0jKUxgcClGimMQgNUn9s2TWC2SM2pcgKBza3Ld2T7l92+cYXwTRPaJ1f8xZqoKSVT00h9rHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9vAWsf+ZsYJU60xFYTjbUd3bKQFTp8nGr5ZtERqgNbM=;
 b=MABc8flMzgZU0Qn6smczy+yTSt1GfFK+7Whxsb+YDzOuCTYugOzhvQkNNbA4f3dq+K01x1YgEOJ9saqOtHdhK5o1JOwEQ/GW4nGywf96jNfo9H88ypq2MUSuorneg8hY0bJkA9+n+fLBg4ZJ/4CeDc/sSlrIEYu+jvOC4hWqUu9+C8erUv4/3HoHvDyk+1LwBZHMfg6tABpHvdD2Tp9C4I5Dn2ZAuyLrYVFYTr1j6Qc+uz3+9N6Kvm3YiK/SsHWp69kngBeigkXPuQffN2OLvNIgewazimhDbI9s2jkFhyawsAP9Jfe/OeWhO6gknJOuij7ckVilxVhvFXSvZ6DvwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by PH7PR11MB6676.namprd11.prod.outlook.com
 (2603:10b6:510:1ae::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:07:22 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:07:22 +0000
Date: Thu, 3 Dec 2026 15:07:12 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Alexander Lobakin
	<aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
	<andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, <netdev@vger.kernel.org>,
	<bpf@vger.kernel.org>, Simon Horman <horms@kernel.org>, Stanislav Fomichev
	<sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
	<song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
	<jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
	<ihor.solodrai@linux.dev>, <intel-wired-lan@lists.osuosl.org>,
	=?iso-8859-1?Q?Cl=E9ment?= Lecigne <clecigne@google.com>, Michal Swiatkowski
	<michal.swiatkowski@linux.intel.com>, Sriram Yagnaraman
	<sriram.yagnaraman@ericsson.com>, Kurt Kanzenbach <kurt@linutronix.de>
Subject: Re: [PATCH net v3 3/4] intel: Copy the exact length of XSk packets
 to skbs
Message-ID: <axF3kKV8j5ouxfng@boxer>
References: <20261203095647.3448925-1-bjorn@kernel.org>
 <20261203095647.3448925-4-bjorn@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203095647.3448925-4-bjorn@kernel.org>
X-ClientProxiedBy: DU2PR04CA0229.eurprd04.prod.outlook.com
 (2603:10a6:10:2b1::24) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|PH7PR11MB6676:EE_
X-MS-Office365-Filtering-Correlation-Id: 482ef7c4-d786-4135-63fa-08df5146bff5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|4143699003|5023799004|18002099003|11063799006|261009223027099003|22082099003|56012099006|10067099003|261021123027099003|261021135927099003|261021130227099003|261022115727099003|261028144727099003|261021133027099003|261102123227099003|261021121427099003|261026135527099003|261026121527099003|261026130827099003|261022105027099003|261022113327099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: x2hE2W0x/5tVWM3xx3FmM3+TUHvCEGQnRfPvb81KGyXVqQLr2l6x8Cvzr1ye6UutMB9sUSTL35zrmp8pknu9fLpXpWRATgK9sVJHsqaEY2F4REKHDWTbUV5gB9t8RNRjioClD9onGCtj8txixrmkaNs8AbJ0CwzQ7grWVn69wmAzdFT0iJLUAuWoKYk1483pONKa9ziTs4WVeH3e/wA29n4CvLru9HTsIxYQkNO6yXSEdjH5SMmVlQW82egORs40THpuFzMhZXbkxYio8xVIbkZ6jsOVxcjN8THVgyIMzYQToOtbE1qJDpzkdTknvKYPi8ORm1MlCd540rFco9UDe08J6JyOdB5i/I9yMUc4q2kaea794AC2jN8mg46iFwrR5ZxB1+KX0x6UOrqlqTJ5lbdBgUF+zbvkA8MuzPc8z1BtoJr8E5wJp7SJDdC21P8L2QJmQWo+CNHXgaMuHrAUFSLvQ6YJ6Q+3+SPuHuxBDMZMcggkoR+p5wjOV7waOtXDiumZhDwM7UdSkmuHaWYlk5OEHNJrG9rxLogj4s/N+e60tW97IRFaccaXmHR/bcTWf5e7BYOAZIj32+a/6K0dgwN5xlEFRqDTfb2sSp9TpyYLXa6Ex1LdAkVcoYNslloZRoYY38vEy6OQwNuuHZrmjQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(4143699003)(5023799004)(18002099003)(11063799006)(261009223027099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261021135927099003)(261021130227099003)(261022115727099003)(261028144727099003)(261021133027099003)(261102123227099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022105027099003)(261022113327099003)(261022075727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?w4VFqQ4/6iLnUGeWsRb9hY5lgSeZ+62/U6t/eq7UpeiVXAL+3HwjF7EBE8?=
 =?iso-8859-1?Q?n++Lk6Eg2ef4ZXalSm5OurmO03XgvIif58CYXEN9aUKl73nwiSXMLFjpYN?=
 =?iso-8859-1?Q?5madhb29lI2DadLZ53N5BdFFkno9BlzKHdm10Quy34VDJB8YXasqfTBpT1?=
 =?iso-8859-1?Q?vbM3fyRarulO/erd9WeR+f2CDF7+YHrr97t05Wi+KuPkwuuJ/6g57JgivD?=
 =?iso-8859-1?Q?gnFKOHlxMeXUttoZbvvNDR98wLdygePrcE8EAn9wgB2Kru2Akw/4Nra4DE?=
 =?iso-8859-1?Q?pQkDN4GY3s04cCVyKuNpx4km2/rT01D7eO6f6Z0gWH+nm99Qw+JyTxmcxY?=
 =?iso-8859-1?Q?3/2zAvxVuc/D7HC/s79fC7b4WkVruocilqgQIxv8vz9aylVdXMUfgHDd+b?=
 =?iso-8859-1?Q?exfwsrsmCfIAtvFyV2SCzk4B4/qUqEk3bo5R+WqBBtOpNysrJoNYVTvLSq?=
 =?iso-8859-1?Q?Un37PjJU4rtx6XB0JW17SZfh94oHYfhz9CK/09qXPFsEuUHh2LK3Y/lBrT?=
 =?iso-8859-1?Q?TkFzRcX5Wd2DcrtrxOCbNPg0UfQdUvjnLzUxUX7u79TUzhug/vGcB1reeC?=
 =?iso-8859-1?Q?73vDrTnxkKzs9RuQ553WhQTJES7GBrTWtxaXY1TldBnGepsazx+DPZB0Lk?=
 =?iso-8859-1?Q?1N8bSyBY0FfaCleUh0vmjn1RxtAJMgnZZMhXvi8iKC0kQWtAvwZ+MVh211?=
 =?iso-8859-1?Q?jIk343auwxixA5rvN/9ehmna2ekKvYJb4rtCkz2Lywc6QS+JA/lNDRNp4Q?=
 =?iso-8859-1?Q?rnnQ4+RFw+JADvf6ah7P89UCkB5FheFhbB6gCk1AgwUjegqMndADeDfJmL?=
 =?iso-8859-1?Q?K4H0qce8hGoOMVs4sLxwSMhajB2RaxXYRzm9SD/F0Gg9oqbCORV1VR7S8l?=
 =?iso-8859-1?Q?dfebTzn/+asMN+9TIuc6foFLjqH9BuKklz8ig0w/EfMXxuLUiuWzCBeVmn?=
 =?iso-8859-1?Q?pg9CzkzT5dJgPLq2+9QaBTaPJ1FK6IM47Dl0sj7NTIP5FE3scDOE5yL8F7?=
 =?iso-8859-1?Q?Wu3xdS6z0AgHONwBDDpFZR0RBza92bQHkXDMjTRMQbwbBcrxJJsLU64i/d?=
 =?iso-8859-1?Q?OqhC64RWB3MK6Qi/cYd1VvgaG9iiFct3nT26yFOVTJTJJrWszNiIJYjpsN?=
 =?iso-8859-1?Q?2arURA52LSCdHCJkqAk0b+fEgZnms4Klfs56tsejwMIb3DLbFCsBDfFAfz?=
 =?iso-8859-1?Q?TSJsDZMIVw6pmu8nEeU2ZPsA8hTo1myD913NMmrzvbuLGXTISN1GPdZAGM?=
 =?iso-8859-1?Q?W58GRPMLoLPsk4v3s9ojTY4zQpBYDWswD8odmF6IhQPivrhnPxCaE0F8XE?=
 =?iso-8859-1?Q?B69AGqKWYlWbyU7GMKGTfM2Z2eGscIU8AWS12Djmqfop7ODeLspdKF3CPM?=
 =?iso-8859-1?Q?mN+GWfemvGNECnNvk302dmZhPq1zpnUXMrvK/sMsnzNS8Mx8N5zmgU9AEO?=
 =?iso-8859-1?Q?ViObQmCcVk6dVLk93S5n7dPTb4wNdcYvxCuAMA2UhTsnjlY9UteOwwEhbK?=
 =?iso-8859-1?Q?j1US7y9h+d2OqqQa0nKE1AXli6/PoKuwAOPXf2QMcrO4eeEodqI6yqjNMC?=
 =?iso-8859-1?Q?/wJwX4YBEW/PyxZGTE0ofFjfzprh74PudiysjmaFViQaSFtW9UeVBdsImD?=
 =?iso-8859-1?Q?KDqeVcTbyqp1wSRNS53J8BDnFupDsHfrqIc+R7pP3/QbulrzLWQhRZWsQW?=
 =?iso-8859-1?Q?mg5U6jNy4TuWF1MvB+Fm9/BzzUNMwYDit/LgJgKqwYLS9kwWRs9CCQ/vgh?=
 =?iso-8859-1?Q?8G3KbUEydzyX6mU9ZeUzPYGqfYdUdIzcT3B2g9efoTFtBy2VDc6dxXnpuw?=
 =?iso-8859-1?Q?yTq5hArIhbtfL42YiUY4DlxBBJ8aGYU=3D?=
X-Exchange-RoutingPolicyChecked: cmd/kN9FPmb7H3/c3xXnQ8EV1zPYsPHKQYtVHZRzh9xtEVxpJIWwlLowP1neMuzeHU3xF7ViaWn/icKn8g5cfpKKVL68XOuLV1+34y9f/YUz6WfjRj+dR/Tl3C7PSCZjD1uvWVRl8zXzg4EskpvJlOiVzoCeiqjwUbm0FFsbVYcXGOcnByo9cZO3yzcaxfditVC9oo0AP/qE3eyAvriy9byrHcFj7LIcWVgVSK7SApIx2g/ES6MlqsxP5qTA1mNHgWuA+FesB9ppUj6O5/1KnbQok9Nm9T3g9/UPkLu8i0qH/AwkjoLbAEirtwi0OlwrjwiuRdoVPOXJX0lqLl1SBg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 482ef7c4-d786-4135-63fa-08df5146bff5
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:07:22.1947
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jlltLeuoy1JvijHfeWhRnWbbsRIOUbTWlu5N09H/J09LoESrSM9TXL/104mg1S4e8R2OqTsDtpKiy1oQCx2hZckADuDW8+FVLiMbWCUMdrY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6676
X-OriginatorOrg: intel.com

On Thu, Dec 03, 2026 at 10:56:44AM +0100, Björn Töpel wrote:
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
> Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
>  drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 3 +--
>  drivers/net/ethernet/intel/igb/igb_xsk.c     | 3 +--
>  drivers/net/ethernet/intel/igc/igc_main.c    | 3 +--
>  drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 3 +--
>  4 files changed, 4 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
> index 5f5f33b2a097..03dd949a16b5 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
> @@ -308,8 +308,7 @@ static struct sk_buff *i40e_construct_skb_zc(struct i40e_ring *rx_ring,
>  	if (unlikely(!skb))
>  		goto out;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
> index ce4a7b58cad2..aa00c36fe63f 100644
> --- a/drivers/net/ethernet/intel/igb/igb_xsk.c
> +++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
> @@ -280,8 +280,7 @@ static struct sk_buff *igb_construct_skb_zc(struct igb_ring *rx_ring,
>  	if (timestamp)
>  		skb_hwtstamps(skb)->hwtstamp = timestamp;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
> index 1fb5f3cbe93c..a3b153bbb081 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -2749,8 +2749,7 @@ static struct sk_buff *igc_construct_skb_zc(struct igc_ring *ring,
>  	if (unlikely(!skb))
>  		return NULL;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> index 89f96c463f02..0d56466956c1 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
> @@ -224,8 +224,7 @@ static struct sk_buff *ixgbe_construct_skb_zc(struct ixgbe_ring *rx_ring,
>  	if (unlikely(!skb))
>  		return NULL;
>  
> -	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
> -	       ALIGN(totalsize, sizeof(long)));
> +	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
>  
>  	if (metasize) {
>  		skb_metadata_set(skb, metasize);
> -- 
> 2.53.1-Meta
> 
> 
