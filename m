Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797951173;
	b=vGVRmgamBgHicBOroodP+FR+JToFlHOt6vbaUzfWrrznKIiWH3YrXiK4irSZFTTJWXOq
	 athtHM3u05x6M2SeYSyqns2Hn3UJ34AYpE4Kb0RJ2QqY+lsMJviGBzRm4T6ikfGPipKEQ
	 37cSBneKJZAXKb4SbWvvAXz3JPRTsnlO/JMxsS1/mutGDISlmxSJ3ZRmvRMVoBDPniOSj
	 7e3jDrd8id5yhARJ1Q7jyOejWu7AAR02Xlsj/RK3hu4gHhrIHnyaa3x1HgK8OxoQ1txOT
	 mmCKKzgQruIHO6X1L1o/DqzJpf6h3zw6GgD64sNjH968D9imQXa0KHSeSVXveo3mrQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951173;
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
	bh=YuAEtOuS5tUs4PPhdLy62iEnllsw4ElaEmmuAOvcxrE=;
	b=rYMhWfHnlaT1yF0/NsftQvWsCW8oqqUimMBBlTYJ6zkfhZbs7NdgRIruLfUstx7ha+ua
	 PLdTTK5zRgOO0NFssmP1YIf03dpAKfGMvjUYRc3EJXmuZM8y7ksFpw8UStfwn3TQIT5kY
	 3IGgxsgpHVBPMw/vAzFMs2hKr7++2j+WwP0ZceeT6uZyvU7Wd3QgNDzxgRlR4onQKmKqY
	 g4usIqh0ENO8Srgz1go1HAG0VixGpCib8XnEUmEHNVNSWDsyoBEPLa7ZueyA9mXJdyfyu
	 4jnl5zlEqB0/dBh8z//4hVsPSf6kseN6L1jchEILRaaobEKPIrwSHz1uLR7Y14/Z9Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HTI7upC3;
	arc=fail smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3CD606A333;
	Tue, 22 Dec 2026 14:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HTI7upC3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797951172; x=1829487172;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=x7O5UvCMbCviQMEkzaRBdMnznRy2VCw1MTO35w/W4OE=;
  b=HTI7upC3NhM1YkeaZM4tqV6nlGC3rro5IU45VoSj4ia6V8UGH4AGNet2
   oCduxRMGZpiaUnB80aoyt9c7fJ4ukrQfMdyr2Tr7NPYatHI2kWP0TFU0b
   HkBQP4PX6mYDt2buNE+njRRPEkTUdcmxPN1iZO5mjApQ6Bto0f9wX5b3i
   0DS5f3fE9wy8rJsLvDTYnD9p4H8E5K5RRj0SjwLs85M2DYdvGhEkTPBBn
   q++RnAny8NqZSxnWMINtCyh3eoecT/l+poOcXVgHFjFjvwzapjU6IEE1f
   dfE4cElp7k1MV7dM6aUWG9smQLH7oaAEkWly0AeT4L2IVl22RdxKHJjFV
   g==;
X-CSE-ConnectionGUID: IE/Q09pWQEGafxHjYo6RBA==
X-CSE-MsgGUID: Tviu7usQRxSLoNgJc2deBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1019786"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1019786"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:52:51 -0800
X-CSE-ConnectionGUID: G48vTrNzQjyzTRw/I3orzg==
X-CSE-MsgGUID: dXcr+knVRriv1PxeT0ii9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19233157"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 06:52:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:52:51 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:52:51 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.10) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:52:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jh2mn1oPgUjRZeYGRyrswkxMthaJRyk5FbLP4ujt4EeYGeaniM5fMEDm9fmyoDuCH+NbKChSTX3CArSRZP6BTEwLRpR2u+KKsPius8/o9vJPn287cFh9ONxnWENeASDv7izQ8ntgcd7myt1xB62KcDym7QFxlnVRLI3wI7iXHbBQezf7JwpK7ywGWTIPDEzIxgVaYqKVaSSZ6iI5oEJKp6OmYj8Lmfa2W0SbG/MwX75WgMaa2MT1vQgxLBEc54gC/uLpPuCQu+jQhXr07k+thAtSmTnQg/uxZ23ak4vVqcy+gm7nr1my8fxhpuWKDo/oZ9S3mAkmj1jhfAqHWubfzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gqwzd7dtq2lCs2tcMxbIGRDOHwMaxvaYsIiYBCSSYkM=;
 b=a/TUEg2tVQt5KQE9im6XKdK7Wy8azh0T7QURHUgaUkA+QtezHRyYgiLfhH4UP9MTKYSjRHVXHqXf9i4kc9rOi2cSRDN2vZ0BQxU+ClNx0JU/1xe/nollUbc3N0ROmQjNZavdfaOSVxG2jEVXhrqSQT7blDLhkp/tuMyYshVnbp5HebL5XrEii7NGPtFfuGsnD36nHmK5P0cGjCJ/grEjrssFPvrQVCwIQcEUqrloXrfFcZwWR+BLhMuUU5eVXS/TlowM64yLSlFg5sX9TXSciCqR+jZOv45JfAXr4rjkR8Rq44bHBXtuHq4HYHgIjely+ZZQMi+bfuOrGYh5kXm2yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by CY2PR11MB861495.namprd11.prod.outlook.com
 (2603:10b6:930:114::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 14:52:49 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 14:52:48 +0000
Date: Tue, 22 Dec 2026 15:52:36 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Magnus Karlsson <magnus.karlsson@intel.com>
CC: <netdev@vger.kernel.org>, <magnus.karlsson@gmail.com>, <sdf@fomichev.me>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>, <bjorn@kernel.org>,
	<kerneljasonxing@gmail.com>, Willem de Bruijn <willemb@google.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
	"Jesper Dangaard Brouer" <hawk@kernel.org>, John Fastabend
	<john.fastabend@gmail.com>, Tirthendu Sarkar <tirthendu.sarkar@intel.com>,
	<bpf@vger.kernel.org>
Subject: Re: [PATCH net] xsk: retry a busy packet instead of moving the Tx
 consumer back
Message-ID: <ayqOtMPv59dNIz97@boxer>
References: <20261217085459.1251993-1-magnus.karlsson@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217085459.1251993-1-magnus.karlsson@intel.com>
X-ClientProxiedBy: DUZP191CA0059.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::13) To LV2PR11MB868673.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|CY2PR11MB861495:EE_
X-MS-Office365-Filtering-Correlation-Id: e7450199-fe65-46d6-0ed1-08df603b3f18
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|56012099006|5023799004|11063799006|6133799003|18002099003|22082099003|261026140227099003|261022113327099003|261021121427099003|261028144727099003|261022075727099003|261026121527099003|261022115727099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: uHp4BmoYgAlPVjFqAtQBy7WMpuTMsNuRAFuh7bn40hG3ymneQUf/NACxVQGamFvd5FpgiXbdX7RxyxBNPcThZKIE9BsUrVEBzdhqP8yPUoA/URN01x4FjYxt0eEabqWHAOfBkdsAORPhz46PCauK9kSjpkSkAdgWzRJW4gF+2ubP/wN0SaCpldUq29WOzKmB+Ddd82CNNic/G5Z206DCUbVzpo3ftBxI0E9E93zn7wJ1QqZmKAgXwRWl1woDAweAuHIh7sf5qk3++0wOU6bhD9mVFH6w9ltwOA3CxjeC+hvH4O48ucEVQMSaHQUPf2CVL5QGLbSAAWNhg6YWX3PafKUK73SJTi5uOftNRwuv+sVEAaMn6DVRaLIhRNyj9bUe22glP2PS6fJJ54yPVCmYHhqIzZJGwWcGEmKzNMGSqdzlgV3NI8Id+H9MKbyvfIe7Z/zQw3MPEgOotaG0kBKtGPjzyDxqQc0CDDsB1ORlp7F9VuhRIUD7pZn7KV/L3WGrAivIovYTFjH3jjJS9J9pDMxKk0U1VhzWCbkxB2yhF9K9ZPhoGwpRRWxm6vFBIcov8qo5GFcIX46tdVcOGs3uwTX6A3m56WMLrPG8SkxBX1ttOPkeV3o+vyXnPfT8j9SMF+DktmQM0l+RYlq5jtpCYVmU+6pW7SG55WMk7d2dwLs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(56012099006)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(261026140227099003)(261022113327099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022115727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?9ReJwB90U1qOkMsi0DvwIr5XOpYkPjy09b/f6Gf2NijK9iMKulMvV3QtDx?=
 =?iso-8859-1?Q?oMgmF/i6B6b6Gwy2mo1YFH1iqdX/pRUk5+e1eNSbWccADPAYP+/PD7Gdwk?=
 =?iso-8859-1?Q?TqllhKAmzgPK6ozQmDlhZ6a8c4Tl4RUmQDZbmu5vLwzsPlrRaDKvwGvKRA?=
 =?iso-8859-1?Q?W5InrHFQam6xQfu9cFBHfbp6dnbhwVIcxAjC77uC8zjFAckEWYImtKaRuF?=
 =?iso-8859-1?Q?jGWBqUU1WoGuKkNynjmFNDKCk6iNJhgsivM2pGvHx7ilxIJDF++uw1lPsV?=
 =?iso-8859-1?Q?9wWTMc98XtluOvyBb/nX0tFs5vbCc89qwkW6CrJnMNrCN9YiglladV7nh4?=
 =?iso-8859-1?Q?dV5BCkpe+f3w161iEObEgBBJE4KZw1Qo9uNp0W29HUancviTRpnMWmzlEQ?=
 =?iso-8859-1?Q?/Hel04mHle8XEuQ4R49wt+xx68rifnwNGtIUHi4wbhbLKRvZtS5z1B/vdH?=
 =?iso-8859-1?Q?/BI+v/q86vB6V9l7xI5vL0jir6yy0M3v3pILnLty3yaBrqu7KGG0W4ObGI?=
 =?iso-8859-1?Q?4L6bBQPNgjuuSTFRuHpf8yxrlqWTVGmDhWYE1A9Meb8LatMiHtab57TCJC?=
 =?iso-8859-1?Q?95eGhibpEKXk4iaQl0a0CzrIShZNrGFB0WNGGqOp1gfJ4+eumyDmPZOD3T?=
 =?iso-8859-1?Q?s4rnliZsVvVKPREio951VlNA5CfNjVwTJpHC4tlLF7R6JZhys+HfBRNK8D?=
 =?iso-8859-1?Q?lOG0N2HJ6hyzoOAza0nEfGBi1D6FY+J17bsKmEnCRJvLDixTT1guzSKCQP?=
 =?iso-8859-1?Q?5ucx4GzH/A5eP8o19KZvkN/5ag83Py6hdhrzAQM6XiLBs6JriTTPgAXxwb?=
 =?iso-8859-1?Q?a2V+aQnLcfRVfUQSDrW9WBTg94XoR51wUEVtr8BIqJobcTU2c69o05pgng?=
 =?iso-8859-1?Q?Rr8qH0aFvkoVWJW9kc+kc66obnKxMKT15i4OHsPcL6uqxIqGBj4CJd4v5n?=
 =?iso-8859-1?Q?0VBQ6A8oHIlom+hU8Og0OQ3f7blfAQCbrW01JHYVRgIWal95u7u5WJnQhm?=
 =?iso-8859-1?Q?eBpQE+KfBOx74scrOuHFRcRImr1pOBsNLDXK8qeed4qdRLvL9cHXomh/7+?=
 =?iso-8859-1?Q?YkaDvPtyYVNBKAMu+69qTeJARw18tymjoUoRdTX/fiq0s29d/XTNp/1QiK?=
 =?iso-8859-1?Q?BrjbpLbuRgARA1MF2/3ZA1ga9h8/6pA4nMDZDJAAnmxdjzfzty6Qj1ig+7?=
 =?iso-8859-1?Q?dSNW6eqwDiSgUl1Mk/WxM41zlqYUsLri/QYpHUXtwy0zEvJubNMeEI0bsu?=
 =?iso-8859-1?Q?zNk6F0FhhwTpbeYpPZo7U1e8Wh/KSDkoqdKLDGmYfUwa+zrFgi7kGRnyOO?=
 =?iso-8859-1?Q?LFMqlaPN8OMh6BU2mn/CW0QmJ9pGMz6XThw6Qg7vAsUs9nEyR9TDFK9nm8?=
 =?iso-8859-1?Q?PjRw0D9ffP54gEgIacXnA2QSJkD6EOL6XLUnWhUmIfTjrHhjgjiI+ZFLmP?=
 =?iso-8859-1?Q?KRSzrR+pC+EfFdxg8ILfPwkGJmflM6d9ZkurPQdbnX+zVo/uf0J1vKs802?=
 =?iso-8859-1?Q?9ZT3fbInPxKkT1608rzP746A3YZ/Trb60baaCWzfxR4M4Eqw5NKRQyNMIO?=
 =?iso-8859-1?Q?5djwdMUvlO3Jcf6LsM8nopqqUgl8/NRf0MrrxBfZVNAqoqfOwgeirsfMfe?=
 =?iso-8859-1?Q?AkdJ63lUf5N2tlnQVA/aduecNFfq4ZQz15owPesscEoryX8b5Qd7YXBL92?=
 =?iso-8859-1?Q?/99uXQaOEzeRq6ciRBfTA08WWyvnh5sBFVjozxFRHT/rE8SxFkA5KqjtCj?=
 =?iso-8859-1?Q?IE+dNoNs4j14GBSprXMsFAvfQsLdfNH3F6FYJFuuy3mUPbkropLyMbECOg?=
 =?iso-8859-1?Q?+vg4l++fg5H5SiVIw8QUlaUvYXpT04Y=3D?=
X-Exchange-RoutingPolicyChecked: Q4MGuQoXLobm9ZMuYLE6BFn2NTeiSfajzZJbwsZG+Upeog+NpqjJ7QXBKbOBn9y1AkOooz8NjUj9/7zI+ZVjLHR19tnV7/6JcTjNvFWP1MxPqezDLnZ9WKrC6MoBJQe34EktzzC4sqShiz7QmTQGRpUh6AyIn/9+VTF+8PoPdZPrDN6OVlpGygifpbwRmfJx6CRFgd6xXMOofyqfyiPhnIZtB9K+RrElqsM5pfOga6ixwTrvfOY73U9rda6Y/AcbpD/q0ApTZJTVxcS/aZL1r42lcusQUiYmM+FN/lJPb4j9l4ZTYPM+tHn0wX76cpicZ+WdpB2sfKH8l7dqPqSFKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e7450199-fe65-46d6-0ed1-08df603b3f18
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:52:48.9048
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HC3p/vICUoRoPb3SMJmlhzDDnDLhGHgIU5y3JcGzTOFbONwrBGLrNQtvqEPSynWGZMjCiMjAq5GHFJwGm3nqQqTVFGww0oa8gt8TatF8utI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY2PR11MB861495
X-OriginatorOrg: intel.com

On Thu, Dec 17, 2026 at 09:54:57AM +0100, Magnus Karlsson wrote:
> When the driver returns NETDEV_TX_BUSY in copy mode, __xsk_generic_xmit()
> puts the descriptors of the packet back on the Tx ring with
> xskq_cons_cancel_n(), so that user space can retry the send. This
> assumes that none of them has been released to user space yet. For a
> multi-buffer packet that does not hold, as its first descriptors can
> already have been released while the rest were read:
> 
> - xskq_cons_peek_desc() refreshes the ring when the cached entries run
>   out, and xskq_cons_get_entries() then publishes cached_cons to the
>   consumer pointer of the ring, or
> 
> - an earlier call returned in the middle of the packet, as max_tx_budget
>   ran out or the completion ring was full, with the packet pending in
>   xs->skb, and __xsk_tx_release() at the out label published the
>   descriptors read so far.
> 
> The second one only takes a packet that straddles the Tx budget, which
> is 32 descriptors by default, and a device queue that is stopped when
> the rest of the packet is sent. Straddling packets are common with
> multi-buffer packets, but as the skbs of a socket are limited by its
> send buffer, a single socket usually only finds the queue stopped if it
> has a raised SO_SNDBUF, shares the queue with other traffic, or the
> device has a small Tx ring. Cancelling all descriptors of the packet
> then moves cached_cons behind the consumer pointer of the ring, and
> __xsk_tx_release() at the out label stores that value, so the consumer
> pointer goes backwards. User space may already have refilled the
> released slots, so the kernel reads its new descriptors as the start of
> the old packet, and the buffers of the released descriptors are never
> completed.
> 
> The descriptors do not need to go back on the Tx ring at all. Their
> buffers are only returned to user space through the completion ring, for
> which the skb already holds reserved entries, so releasing the Tx ring
> slots is safe. Keep the complete packet in xs->skb instead, marked with
> the new skb_ready, and retry it first in the next call. As a driver can
> change skb->dev before it returns NETDEV_TX_BUSY, as veth does when it
> has started to forward the skb to its peer, skb->dev is set to the bound
> device again before the retry. User space still gets -EAGAIN, no packet
> is dropped, and the order of the packets is kept. A packet still pending
> when the socket is released is dropped there, as a partial one already
> is. xskq_cons_cancel_n() and xsk_consume_skb() have no users left and
> are removed, so that the Tx consumer cannot be moved back again.
> 
> This bug was found by an AI while implementing something else. I have
> written a test for it that can trigger the problem. This test will be
> added to the selftests in net-next.
> 
> Fixes: cf24f5a5feea ("xsk: add support for AF_XDP multi-buffer on Tx path")
> Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>

I've been staring at this for a while, bloody generic xmit...

Not super happy with yet another boolean within xdp_sock dedicated for
dealing with this too complex path, but end result is simpler.

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
> 
> I will be on vacation next week, so Björn has gracefully accepted to
> answer any questions during that time period and take this fix
> forward.
> ---
>  include/net/xdp_sock.h |  4 ++-
>  net/xdp/xsk.c          | 72 ++++++++++++++++++++++--------------------
>  net/xdp/xsk_queue.h    |  5 ---
>  3 files changed, 40 insertions(+), 41 deletions(-)
> 
> diff --git a/include/net/xdp_sock.h b/include/net/xdp_sock.h
> index 6e70b320b399..1ba55733f07f 100644
> --- a/include/net/xdp_sock.h
> +++ b/include/net/xdp_sock.h
> @@ -77,9 +77,11 @@ struct xdp_sock {
>  
>  	/* When __xsk_generic_xmit() must return before it sees the EOP descriptor for the current
>  	 * packet, the partially built skb is saved here so that packet building can resume in next
> -	 * call of __xsk_generic_xmit().
> +	 * call of __xsk_generic_xmit(). A complete packet that the device was too busy to take is
> +	 * also saved here, with skb_ready set, so that the next call retries it first.
>  	 */
>  	struct sk_buff *skb;
> +	bool skb_ready;
>  	bool drain_cont;
>  
>  	struct list_head map_list;
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 0318e02e8e0c..1e9f243de05e 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -950,24 +950,6 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
>  	return 0;
>  }
>  
> -static void xsk_consume_skb(struct sk_buff *skb)
> -{
> -	struct xdp_sock *xs = xdp_sk(skb->sk);
> -	u32 num_descs = xsk_get_num_desc(skb);
> -	struct xsk_addrs *xsk_addr;
> -
> -	if (unlikely(!xsk_skb_destructor_is_addr(skb))) {
> -		xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
> -		kmem_cache_free(xsk_tx_generic_cache, xsk_addr);
> -	}
> -
> -	skb->destructor = sock_wfree;
> -	xsk_cq_cancel_locked(xs->pool, num_descs);
> -	/* Free skb without triggering the perf drop trace */
> -	consume_skb(skb);
> -	xs->skb = NULL;
> -}
> -
>  static void xsk_drop_skb(struct sk_buff *skb)
>  {
>  	struct xdp_sock *xs = xdp_sk(skb->sk);
> @@ -975,6 +957,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
>  	xs->tx->invalid_descs += xsk_get_num_desc(skb);
>  	consume_skb(skb);
>  	xs->skb = NULL;
> +	xs->skb_ready = false;
>  }
>  
>  static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
> @@ -1271,6 +1254,30 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
>  	return ERR_PTR(err);
>  }
>  
> +/* Transmit a complete packet. On NETDEV_TX_BUSY, it is kept in xs->skb and
> + * retried first in the next call, as its descriptors may already have been
> + * released to user space, so they cannot be put back on the Tx ring.
> + */
> +static int xsk_xmit_skb(struct xdp_sock *xs, struct sk_buff *skb)
> +{
> +	int err = __dev_direct_xmit(skb, xs->queue_id);
> +
> +	if (err == NETDEV_TX_BUSY) {
> +		xs->skb = skb;
> +		xs->skb_ready = true;
> +		/* Tell user-space to retry the send */
> +		return -EAGAIN;
> +	}
> +
> +	xs->skb = NULL;
> +	xs->skb_ready = false;
> +	/* Ignore NET_XMIT_CN as packet might have been sent */
> +	if (err == NET_XMIT_DROP)
> +		/* SKB completed but not sent */
> +		return -EBUSY;
> +	return err;
> +}
> +
>  static int __xsk_generic_xmit(struct sock *sk)
>  {
>  	struct xdp_sock *xs = xdp_sk(sk);
> @@ -1292,6 +1299,16 @@ static int __xsk_generic_xmit(struct sock *sk)
>  	if (xs->queue_id >= xs->dev->real_num_tx_queues)
>  		goto out;
>  
> +	if (unlikely(xs->skb_ready)) {
> +		/* A driver that returned NETDEV_TX_BUSY can have changed
> +		 * skb->dev, as veth does when it forwards the skb to its peer.
> +		 */
> +		xs->skb->dev = xs->dev;
> +		err = xsk_xmit_skb(xs, xs->skb);
> +		if (err < 0)
> +			goto out;
> +	}
> +
>  	max_batch = READ_ONCE(xs->max_tx_budget);
>  	while (xskq_cons_peek_desc(xs->tx, &desc, xs->pool)) {
>  		if (max_batch-- == 0) {
> @@ -1342,24 +1359,9 @@ static int __xsk_generic_xmit(struct sock *sk)
>  			goto out;
>  		}
>  
> -		err = __dev_direct_xmit(skb, xs->queue_id);
> -		if  (err == NETDEV_TX_BUSY) {
> -			/* Tell user-space to retry the send */
> -			xskq_cons_cancel_n(xs->tx, xsk_get_num_desc(skb));
> -			xsk_consume_skb(skb);
> -			err = -EAGAIN;
> -			goto out;
> -		}
> -
> -		/* Ignore NET_XMIT_CN as packet might have been sent */
> -		if (err == NET_XMIT_DROP) {
> -			/* SKB completed but not sent */
> -			err = -EBUSY;
> -			xs->skb = NULL;
> +		err = xsk_xmit_skb(xs, skb);
> +		if (err < 0)
>  			goto out;
> -		}
> -
> -		xs->skb = NULL;
>  	}
>  
>  	if (xskq_has_descs(xs->tx)) {
> diff --git a/net/xdp/xsk_queue.h b/net/xdp/xsk_queue.h
> index 1bc42c8902f4..7428ebddf78a 100644
> --- a/net/xdp/xsk_queue.h
> +++ b/net/xdp/xsk_queue.h
> @@ -390,11 +390,6 @@ static inline void xskq_cons_release(struct xsk_queue *q)
>  	q->cached_cons++;
>  }
>  
> -static inline void xskq_cons_cancel_n(struct xsk_queue *q, u32 cnt)
> -{
> -	q->cached_cons -= cnt;
> -}
> -
>  static inline u32 xskq_cons_present_entries(struct xsk_queue *q)
>  {
>  	/* No barriers needed since data is not accessed */
> -- 
> 2.38.1
> 
