Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797979289;
	b=LjmCPuHVx9qq6x5UIUMRb+r0twur6aePP7FVujqwiS+8ZTXh3HZ5mHOrQDCbhBX6i8vL
	 jZBa4+bmqIAKwUuDL7PVZcvRRqziH/A//KBJfT6PKIUafMDv7X9dDnLExrFOS8/WjFz7U
	 evuSnhWfvHJXt053b9QdOaMlapEXqYKLrDuLI/ObxrNhMDYWA03cmTmnAhVUfMmCA5hKE
	 Obmn8qbC1HfWbmmyH413phZFwSQyymhlLw4RQug+QOH0l/D4KHkfkcJB2ZAtGPSPYYxOY
	 Zo1m0J90dfc1Ovh+ihvWcUuJOTyMiPADF/FejG6NzplCL46LgVsYCmn1wOWG6R92dxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979289;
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
	bh=XijRSwp+NdxhFIq2jUVgSkb3zyAY1udB5SD14QgvhnM=;
	b=4Z3BjICqtJxj6ZB93QbI9R5a9cP5QX2xf0UpWGUHKFUPP6ClPCY9RSVriMCHbfHQn1HZ
	 dlplkusMSDzJ9Htj0haIRb6uAg8/aXizQj/qhUYZDmRlunPBPcQnPZeaQZR8Yb1KnMxoy
	 Itt6l0ol5ej4F9Gs61cflgHamWNZ0jTz3SiVZ98wWEdHfrv7W0UArXHOQnxOexpsFfe3u
	 9a9NNM4+4u5D8IYqOoJcjQ0WMDvrhJjHrKgTqHX3j0ydHDY39sHeQMV1rruukQ785Nh0C
	 GKNIuR2I942nC0wfeIaefiSKBG4fkxqOjO4VQ5OpicLVtbUDXQVvvs6EgFVW2OWbn+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Izr4L9C3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EEE606A31A;
	Tue, 22 Dec 2026 22:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Izr4L9C3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797979288; x=1829515288;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=XijRSwp+NdxhFIq2jUVgSkb3zyAY1udB5SD14QgvhnM=;
  b=Izr4L9C3Qkb2UQojtBInM7KBiLvrMg4WAyQejvPn8r/pY9V01leW+5gg
   TWyzitsjc4TqiC15x3z51X4l1g4xgGJDhn+CEwG3DLKku0DEYGdxPknjz
   94RQwQIk0L2jMk6BpCxZYu1Xe9Mhkpy0xAQaFZTH5a1fq++AZoAMDR6sx
   J9dPxqByIC+rVNmM6T/YKCS02V/UD9bqNACdY5E5mxkca231S9nHDIOfg
   KZ3tzztOjCrMnDyXLqbfR5iJ2MvgZKa34MTPAGq6TQXYhnMaqCSOftM19
   Go7kU6FQ2Z24ubKjTEljTL9Iq1Qo6IGkV1Ka70py544EaP1lOEDuytjEH
   A==;
X-CSE-ConnectionGUID: ugf9SUAWSOeSlBDnJp+pBg==
X-CSE-MsgGUID: y6UwCVOTRMuAP1ooN1cxkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7094460"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7094460"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 14:41:27 -0800
X-CSE-ConnectionGUID: pYaXEie0TGWrJ0Z9w/fttg==
X-CSE-MsgGUID: waHbwyPBTWezX+H93lMXjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19699648"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 14:41:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 14:41:26 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 14:41:26 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 14:41:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aAIxPisqboiXGNX4uTWGl7mFYn/bOWG1gQS8K52Vytoz/m7DyzS3vNoNvO/vILNOgoGwBnnhyCMBckOgo24BOR2+4C5QGq7UOAoBTcFahUztrqzTYS/G7bt5R/myMehzBi4ow1MPYAhtBoSA/Y2JDj3m2xSq1/I31Cz8kozI8uwZ+4l0blz4Zxf8icDqOobJaO1gy98h1C0CxNnA4zgdDA+gNt339lckedTkJnvdbH5T4p0OkaIMlImrWeL8W9QiCjzyG8SOGvkdUQYyUGUJvzIPQnir03WB9KGUFPnXvzZlPq7WaHU1xrGUVjBQz564yi0qCSWBVPLzLWY2rw0/Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XijRSwp+NdxhFIq2jUVgSkb3zyAY1udB5SD14QgvhnM=;
 b=Wczrl7gEKKX1QteeprSXgEOvDS61Ee6p1fPYaxLf0qIk8SCBNvnwGw+RUGk7X9qlLGTHxVn7WYmStyVemLJMUxtlP4LqIyDoiOLuAGEhlIfck+oBh+KnQGMAJAV14l1GzvN5xo3IvvWZ/DJkUx60arGyi46OxqwWGoa9rRvBIlY59Lun4T3wKtSK7avIfwJfl+UVOTsEPh1uBjU/PmpgUyAbhGqs4zMsAF+09zgv1WgZ6+946cBnOe+bruaoTd0Tjd1t8lS9joCNXcYbJ18NDGdpCuJ9hzyBmdjOs7nvaywxXHjSa4oGbqXDRuucdniuZyyrtb3Cc1kKvq1dK8Vjeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by IA3PR11MB163182.namprd11.prod.outlook.com
 (2603:10b6:208:54b::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 22:41:21 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 22:41:21 +0000
Date: Tue, 22 Dec 2026 23:41:06 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Graeme Smecher <gsmecher@t0.technology>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<bpf@vger.kernel.org>, Tony Nguyen <anthony.l.nguyen@intel.com>, "Przemek
 Kitszel" <przemyslaw.kitszel@intel.com>, Jacob Keller
	<jacob.e.keller@intel.com>, Alexander Lobakin <aleksander.lobakin@intel.com>,
	Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
	"Jesper Dangaard Brouer" <hawk@kernel.org>, John Fastabend
	<john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
Message-ID: <ayr8goQim7bviVN8@boxer>
References: <20261216231711.8020-2-gsmecher@t0.technology>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216231711.8020-2-gsmecher@t0.technology>
X-ClientProxiedBy: DUZP191CA0041.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::20) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|IA3PR11MB163182:EE_
X-MS-Office365-Filtering-Correlation-Id: e15aa6cd-b24d-4bf3-3419-08df607cb391
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|366016|23010399003|10067099003|18002099003|22082099003|261009223027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|11063799006|5023799004|56012099006|261028144727099003|260925021911599003|260925021311599003|261102123227099003|260925022911599003;
X-Microsoft-Antispam-Message-Info: DxXNxduYdNwYu67NuZlCKRU0HBmd13eQ1QfTQssW18ylt2l2IjmVlZeaMkcDO8YkrfnD+9tTE0x0RcB4y6l4Ucvwa2IH1uXuaqMwlGpk0x7XUK5PNBQUtuk0kfnMRpc6EtRJNGYvnGtDsyBpEzU9cJ3icGlQHBofktOWbVnmOJqJbLLT+d0Gno2TcGB9YTcGH1FB75hr1yl2MQcetWD8gFN5YluS949wofWsP6Xi2hz4rZU+6k1/A17mMAScxGgv9+dAH0WRFgD5Izb0T+biio7T4Jvl43aeD477XhwG8e0icfv0Gc3xPWaKj1YbnrD3E5KzShKohCkgRG5S+QvdmMVN3lZCuHLbMNtUUaRLaTESL2ZPDa5sPRvj81hUHTc+XOZkBQd0hErw9ssZHYeMwl4OsUMeQTpSUhHU7JF/NL7hV/Wp/cTVC0Psbd3IYKCBgH7BZCFRZ6AxpplC7vKnSDJiSHqpRdsBXLJTwqVw9WelnHqU24Cedhsyb1/ZoY0E+/6aKU0Kmw1QmPixMCm0oLhwFsR25RoS24QUUO712tk9Y5FjqpwM0D+E7MxEbZqrRkMTtEeknOzPpEbkfqNMGwOSeb2JnIWI4fMHPbtep/iRtnBP6avjKXfsSYJrbK4MfG7fHItfVdn0heMgYsC5lXFGJyMb+6/fJ3pnRK7OuTk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(366016)(23010399003)(10067099003)(18002099003)(22082099003)(261009223027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(11063799006)(5023799004)(56012099006)(261028144727099003)(260925021911599003)(260925021311599003)(261102123227099003)(260925022911599003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3DzALnUtKEw3zvBM6T6To8iPXHplsTGVHCbwZgqmnMHna0AZQ+LdM1gB7GL5?=
 =?us-ascii?Q?7QHj09tWUEwJPjZ54hziHqrFKjK9BfrT2eewm3rq9UJafrtzRbw4B1lDiEV3?=
 =?us-ascii?Q?iHBz+0k6bVTo0uD7EKvmJ8W6uhXLb/k65h3GJfSvyFQ6pJcy4zeVM/beR/hV?=
 =?us-ascii?Q?93kZ4NzB3D3LkLkSGQsevCE1tBYdeVKoRb+981+mU/hho5y7ellFER3AEhkd?=
 =?us-ascii?Q?pzIGKdyY1aC1r1YGMIeovoZ4qvVXu0xleNWJp66FbxIjHxCUBt1r9SBIOWV4?=
 =?us-ascii?Q?EmvgnouwILB2MZcqPSyA1o3P1c4aMrBv8CRYxeCeGgNOWr7mHSPMRJHzmJzU?=
 =?us-ascii?Q?dnhvo7hjPOS4zAkAVirxWdNihw9Eb0rzTTDQWX8YAyzRTRSF+NbTJ9e1tZou?=
 =?us-ascii?Q?HScd9N4Q2xHj+rEJxaG6EuvofOnymo+4N3WyKtt/rryDcGcuT22BQE0k0WDs?=
 =?us-ascii?Q?SuoruTUDImwzChBbjjTpj9xDlJR96ioChnO8VEl4c6IIjPhozoIM/+L2s7RE?=
 =?us-ascii?Q?aSypVC/BThk7eemAoMBhVEHGdZCmWoBH6pq3Q/SX5BoYuj+pg4ka2rvXpBWl?=
 =?us-ascii?Q?CfDiz+UWgk34opgQkw8Wpo0af185NMPhRMwWQ402WDjuPCGvReBvufgjiibQ?=
 =?us-ascii?Q?N0b3Rxg33ZlCxMcPTKsbxDuB8J9egXTUFfk502ItJVOtcAz65DGTVaHTTxqO?=
 =?us-ascii?Q?aHYSKQ5IizzjtrumRfEGKhWEL3wY6v7/UXfKs7As6Ed9uMJ6kDmYvhJWvh/c?=
 =?us-ascii?Q?3nH6mZIfNbsMJ56ZaAQ19+WmbXoTaYZD8QtuYzSGK/EwdjZ4ktIgQ3TghgGk?=
 =?us-ascii?Q?ZhG64IvVS+qqO4QIgrx730N+Ta7KHaym98zYDyIuZJXYrPNIBm8TSbrSwLtQ?=
 =?us-ascii?Q?kdQ41NExAPkwYUTPYBFtVECdFy/KQ5FC3WIl09FRon7IBwxLqCUQit2C+fZQ?=
 =?us-ascii?Q?+B/SFEWafZb7/XSmNKlOeaHDooiOPCt4qg/rZcfzJLj5JdvDicgTrBwuLGsy?=
 =?us-ascii?Q?Bygw/nfDYxTPdOQBokYtGu61gScSX45HSqN4KzReTdn5VbofE6D3TWLsDAgH?=
 =?us-ascii?Q?43eXHBJn7Q2fwr5kFLxi+s61uqe2GHQd9QMW7OHTABtKkIt7LzH0Vgg0LAPl?=
 =?us-ascii?Q?JBXbnwOsEtcY5r9I1Yve8FjWVNbCTmXSUgaB6lhNCAKcAIRHlWtXGdQPDncl?=
 =?us-ascii?Q?fRR8BJqSK/mFZ9r4ATITbdKtA1Rp+AXYA2Lk8Pou7Ea2Yw6VKCshOJW572rS?=
 =?us-ascii?Q?ixNFAachLf9f6OUvX2dVyALI6qWESS/1KlUL6M5CO0xFTeGzsKQ78nEPJDMD?=
 =?us-ascii?Q?3PIuCiWIfjq4fG9sAPwdkEM19VCmq94H/H7zv8zuGapMgiL8r5Ug5xUzwaqw?=
 =?us-ascii?Q?CeSkHDyX5Uia2OiTJHzqC6bITRGMacx8MbFwxcLrhJcSi1HBydYtLY4QclEF?=
 =?us-ascii?Q?eIeyWTgv6O2SWgrYvtX08zlhFaUe9o0UC8ZE+8y1eNqVqH1EktvbgRhRn9tC?=
 =?us-ascii?Q?4PLZfF57UNlvcC8JArkx+iI/RKsjDT832Nbz7cUNW7FJFdED4tvZesvU7QUl?=
 =?us-ascii?Q?RAQ5djyBbOl+cMJ/tSiPbyLRFRfq8KTR14loug2WfbA0tk/DAjKrKAsEt4+M?=
 =?us-ascii?Q?XikYTNKaZ3oT4SMYFskTQbMkA/hL4lfeSccxfdxTWxMWblKbqsmdqk/91ygM?=
 =?us-ascii?Q?6+mHlmWM9V5a4bWkL7Q1PmzMD4fTZ/3qgeAqxrLJHdVHTxJEOeciNUZiyfBS?=
 =?us-ascii?Q?yisxD+8+1zd+yWA0OAorfH/Nw4VkiM0=3D?=
X-Exchange-RoutingPolicyChecked: MIC61DlAtUSbtZF4/Qh/TPqF+O/zi+w71a7TBJnz1lp+S3KctuxzCw1fbxsjMNaQQ7Nkti/yqIlzhcnHjj5RS+w77snvtoILAp7FebwiCfcrP7tZ45PH0Wg61NUnYB7PVbJ3hvyByWbwSfpPF7isnhpwGgWzfvPKhpTlS6FUfr9i+eu1csidY6nOy+kLz/5Hnvic1zw++JavlOzWF0To4YUAYh2KB80WxHAb7a4ppBMc0NvSvNQ3Qk4pi7u4DAclpZLIwIxpnOw8MgLOJS1RyRxWpig7CUngmV3KJhaGdPrQ7exFOH1fLL1d+IQgLmCQd2GO7E84dwLnPPAj5lG49w==
X-MS-Exchange-CrossTenant-Network-Message-Id: e15aa6cd-b24d-4bf3-3419-08df607cb391
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:41:21.5936
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: H987XHxctAsXGvVU+aTzxHvkVt7zaatx+RcvMtMCnRExbobvieGoGBxVLAVY7FOn1gzvU0HLCJkBaQjOBycIN4RmSMQt51hX3HNvepH7Ouo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB163182
X-OriginatorOrg: intel.com

On Wed, Dec 16, 2026 at 04:17:12PM -0700, Graeme Smecher wrote:
> ice_vsi_cfg_rxq() allocates xdp_buf without freeing the old array. It is
> leaked when an AF_XDP socket is bound, as ice_xsk_pool_setup() has just
> allocated one, and each time the interface is reconfigured while the socket
> is open. kmemleak reports:
> 
>   unreferenced object 0xffff88812113c000 (size 16384):
>     __kmalloc_noprof+0x625/0x890
>     ice_realloc_rx_xdp_bufs+0x4c/0xe0 [ice]
>     ice_xsk_pool_setup+0x184/0x710 [ice]
>     ice_xdp+0x13f/0xd50 [ice]
>     xp_assign_dev+0x8fa/0xde0
>     xsk_bind+0x5ca/0x19e0
> 
> Free the old array once the new one is allocated. If that fails, the ring
> keeps the old one, as it did before the commit below.
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Cc: stable@vger.kernel.org
> Signed-off-by: Graeme Smecher <gsmecher@t0.technology>

Thanks for catching this. The fix is correct, but I would rather remove
ice_realloc_rx_xdp_bufs() than fixing it. We have a good clean-up
opportunity here.

It is a leftover from before the page pool conversion. Back then,
ice_setup_rx_ring() allocated the rx_buf array and ice_free_rx_ring()
freed it, so the zero-copy array had to be swapped in and out when a pool
was attached or detached; see:

617f3e1b588c ("ice: xsk: allocate separate memory for XDP SW ring") and
7e753eb675f0 ("ice: Fix DMA mappings leak").

Since 93f53db9f9dc, rx_fqes, which shares a union with xdp_buf, is created
in ice_vsi_cfg_rxq() and destroyed in ice_clean_rx_ring(), so there is
nothing left to swap with. xdp_buf can simply have the same lifetime:
allocate it in the XSK branch of ice_vsi_cfg_rxq() and free it in
ice_xsk_clean_rx_ring(). When the queue pair is running,
ice_xsk_pool_setup() reconfigures it through ice_qp_dis()/ice_qp_ena()
anyway, so it does not need to touch the array at all.

Something like below.

diff --git a/drivers/net/ethernet/intel/ice/ice_base.c b/drivers/net/ethernet/intel/ice/ice_base.c
index 3c44e112acf9..2517104115ea 100644
--- a/drivers/net/ethernet/intel/ice/ice_base.c
+++ b/drivers/net/ethernet/intel/ice/ice_base.c
@@ -666,10 +666,6 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 	if (ring->vsi->type == ICE_VSI_PF || ring->vsi->type == ICE_VSI_SF ||
 	    ring->vsi->type == ICE_VSI_LB) {
 		ice_rx_xsk_pool(ring);
-		err = ice_realloc_rx_xdp_bufs(ring, ring->xsk_pool);
-		if (err)
-			return err;
-
 		if (ring->xsk_pool) {
 			u32 frag_size =
 				xsk_pool_get_rx_frag_step(ring->xsk_pool);
@@ -688,6 +684,11 @@ static int ice_vsi_cfg_rxq(struct ice_rx_ring *ring)
 
 			dev_info(dev, "Registered XDP mem model MEM_TYPE_XSK_BUFF_POOL on Rx ring %d\n",
 				 ring->q_index);
+
+			ring->xdp_buf = kzalloc_objs(*ring->xdp_buf,
+						     ring->count);
+			if (!ring->xdp_buf)
+				return -ENOMEM;
 		} else {
 			err = ice_rxq_pp_create(ring);
 			if (err)
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index f971e35fc8e7..bea881accf66 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -593,10 +593,6 @@ void ice_free_rx_ring(struct ice_rx_ring *rx_ring)
 
 	ice_clean_rx_ring(rx_ring);
 	WRITE_ONCE(rx_ring->xdp_prog, NULL);
-	if (rx_ring->xsk_pool) {
-		kfree(rx_ring->xdp_buf);
-		rx_ring->xdp_buf = NULL;
-	}
 
 	if (rx_ring->desc) {
 		size = ALIGN(rx_ring->count * sizeof(union ice_32byte_rx_desc),
diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
index 0c1ce3e86a45..e60271a0f64f 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.c
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
@@ -161,31 +161,6 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 	return 0;
 }
 
-/**
- * ice_realloc_rx_xdp_bufs - reallocate for either XSK or normal buffer
- * @rx_ring: Rx ring
- * @pool_present: is pool for XSK present
- *
- * Try allocating memory and return ENOMEM, if failed to allocate.
- * If allocation was successful, substitute buffer with allocated one.
- * Returns 0 on success, negative on failure
- */
-int
-ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
-{
-	if (pool_present) {
-		rx_ring->xdp_buf = kzalloc_objs(*rx_ring->xdp_buf,
-						rx_ring->count);
-		if (!rx_ring->xdp_buf)
-			return -ENOMEM;
-	} else {
-		kfree(rx_ring->xdp_buf);
-		rx_ring->xdp_buf = NULL;
-	}
-
-	return 0;
-}
-
 /**
  * ice_xsk_pool_setup - enable/disable a buffer pool region depending on its state
  * @vsi: Current VSI
@@ -196,7 +171,6 @@ ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
  */
 int ice_xsk_pool_setup(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 {
-	struct ice_rx_ring *rx_ring = vsi->rx_rings[qid];
 	bool if_running, pool_present = !!pool;
 	int ret = 0, pool_failure = 0;
 
@@ -215,10 +189,6 @@ int ice_xsk_pool_setup(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
 			netdev_err(vsi->netdev, "ice_qp_dis error = %d\n", ret);
 			goto xsk_pool_if_up;
 		}
-
-		ret = ice_realloc_rx_xdp_bufs(rx_ring, pool_present);
-		if (ret)
-			goto xsk_pool_if_up;
 	}
 
 	pool_failure = pool_present ? ice_xsk_pool_enable(vsi, pool, qid) :
@@ -925,6 +895,9 @@ void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring)
 		if (ntc >= rx_ring->count)
 			ntc = 0;
 	}
+
+	kfree(rx_ring->xdp_buf);
+	rx_ring->xdp_buf = NULL;
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.h b/drivers/net/ethernet/intel/ice/ice_xsk.h
index 5275fcedc9e1..cf56222c6052 100644
--- a/drivers/net/ethernet/intel/ice/ice_xsk.h
+++ b/drivers/net/ethernet/intel/ice/ice_xsk.h
@@ -22,7 +22,6 @@ bool ice_xsk_any_rx_ring_ena(struct ice_vsi *vsi);
 void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring);
 void ice_xsk_clean_xdp_ring(struct ice_tx_ring *xdp_ring);
 bool ice_xmit_zc(struct ice_tx_ring *xdp_ring, struct xsk_buff_pool *xsk_pool);
-int ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present);
 void ice_qvec_cfg_msix(struct ice_vsi *vsi, struct ice_q_vector *q_vector,
 		       u16 qid);
 void ice_qvec_toggle_napi(struct ice_vsi *vsi, struct ice_q_vector *q_vector,
@@ -76,13 +75,6 @@ ice_xsk_wakeup(struct net_device __always_unused *netdev,
 static inline void ice_xsk_clean_rx_ring(struct ice_rx_ring *rx_ring) { }
 static inline void ice_xsk_clean_xdp_ring(struct ice_tx_ring *xdp_ring) { }
 
-static inline int
-ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring,
-			bool __always_unused pool_present)
-{
-	return 0;
-}
-
 static inline void
 ice_qvec_cfg_msix(struct ice_vsi *vsi, struct ice_q_vector *q_vector,
 		  u16 qid) { }


Could you send this as v2?

Tomorrow I will take it for a spin on my side and run the xsk test suite
against ice setup, your tests would be much appreciated as well.

Thanks,
Maciej

> ---
> AI assisted (Opus 5.5).
> 
> Independent of the AF_XDP zero-copy series, can be applied in any order.
> 
>  drivers/net/ethernet/intel/ice/ice_xsk.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_xsk.c b/drivers/net/ethernet/intel/ice/ice_xsk.c
> index 0c1ce3e86a45..22d466edf61f 100644
> --- a/drivers/net/ethernet/intel/ice/ice_xsk.c
> +++ b/drivers/net/ethernet/intel/ice/ice_xsk.c
> @@ -173,16 +173,17 @@ ice_xsk_pool_enable(struct ice_vsi *vsi, struct xsk_buff_pool *pool, u16 qid)
>  int
>  ice_realloc_rx_xdp_bufs(struct ice_rx_ring *rx_ring, bool pool_present)
>  {
> +	struct xdp_buff **xdp_buf = NULL;
> +
>  	if (pool_present) {
> -		rx_ring->xdp_buf = kzalloc_objs(*rx_ring->xdp_buf,
> -						rx_ring->count);
> -		if (!rx_ring->xdp_buf)
> +		xdp_buf = kzalloc_objs(*xdp_buf, rx_ring->count);
> +		if (!xdp_buf)
>  			return -ENOMEM;
> -	} else {
> -		kfree(rx_ring->xdp_buf);
> -		rx_ring->xdp_buf = NULL;
>  	}
>  
> +	kfree(rx_ring->xdp_buf);
> +	rx_ring->xdp_buf = xdp_buf;
> +
>  	return 0;
>  }
>  
> 
> base-commit: f998ab28f0c6bbb102422bdec090ed008ddc5103
> -- 
> 2.47.3
> 
> 
