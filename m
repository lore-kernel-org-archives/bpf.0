Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796251816;
	b=1tehOBhwVzhpKfnoWs8Bprbma5hkSbA6Py/0nY9HJGqNaNF6vykc/mHVL3cn7OwzUCQt
	 YA+obpKNRFiJtIHVS4frSMsdZb7uLNfDtTT5aFJr1VSRLDRLMw/d6krbezgD0PtgD/IHa
	 TP+96DGkhwNM+D8ZIHT1V+JkhgA1PApGiNIyUsYGj0r9dgq0cjvhHqP81TX+Y8DpJKLs7
	 t9S3Hk02d+9ZlC7aFQThHXTFVLz6/7gzZi6C+6HvmIUb7w7WHV4g+OowedCZXgwyau++Y
	 qW1QztgEyrl8PJ4zQxaXBU6oI+bB0FGnpVADXuKAX+eaUvpR7Xrzum3RUGdIDIqQWRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251816;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=L83RKWd4Tu+fE4iOwyTQTi6w80aomN0IutV331ktSeE=;
	b=NCZ/fio0Jvzn0AltAwLxzLGVsaS8LkLfaQy+L4omwEB7CyU2fSvnh7gP0lZHtyzF/G+H
	 argMAvCw9Y85IE+GiKO8mPMNfGbCs5akbDsXT9wV6yE1vbIHWQyYpZahH8/lKrxVVUh+l
	 J9tR1dy3e9VU2WOYDSNeEmzxnH/eTsIvP+5UpbjJXddoSZpWTplmbiMWynz6nbCT3VibH
	 s0zNDNKOd+C2420jD6itkMm012qkDsy3/orkmuOItO+jo7ZrbgAjnzp0FrlKF87F3ZLgC
	 dibSBZS8VW7ZtxrLZD6jJDLUePA2Y2bcQzvky3YrHTjzf5QnDWxbxNRKscngvjQgVbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=yacoub.de;
	spf=pass smtp.mailfrom=yacoub.de;
	dkim=pass header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=P5C8yGHl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.131
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020131.outbound.protection.outlook.com [52.101.69.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5076860A2634;
	Wed,  2 Dec 2026 22:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5076860A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yacoub.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yacoub.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=P5C8yGHl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MMRp3z1sZS6OVvpsXn1agxFo5QMQtgTobsW3VNjrymRZ/sU2SOwLdwdqyi3c3v/qyn19UUaCbium1jlMt6xiaRKBKKUEbu0iW0C8qzqmJJhqeY8/hUmHvthgvtibe5J29TwiQQ4dkN6QxhHuwwcsZYuwEHz4nqER8Q9xwt4zIEfq1CXZiVgLxQhMJJEV8HcnP+qfnE4XgxsjJxQFFZEU3f/qxdjlhQuA+PVquuUbQzq8d9cYy1ux4lpuZv6fyywWDM6/MfZV/OEeN41KWRP9nxa9IzmdWDFXbH2jJHEsXnUdCBpvPyqnj0zb9O1yrzDMy7Z2Ma8ykePoghltxnCwgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L83RKWd4Tu+fE4iOwyTQTi6w80aomN0IutV331ktSeE=;
 b=GjdiyH7x8qvK322jRT0yU4wST6CYsTqTFOEeemODfZHgFbDd0nxW8bDUfNo+1gFdoP/3dh0GPHUhlol25EPeJTMDF+vaYryA1yvLK7x70GpgJaCd8VLjfynvCtEvbfqpz24hvONAP0C698iRXI3w5v7VcPpitIIIhPYWO9Oc5xGpqN8jWd2DWjqyk9hsJmnIWEYXXq6WEOkUECrojeaLRNApSObd8G6siOguAqWmvCU421gz6p/rWYnnWo4wew68Ot08KEZE2/3r4zoWk+6P6RACY1qF1DNnUrcAHxfyxISM5S9w9EGGbTwA4TSVDY3MG7t17EVI9nJzEX+72z9W9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=yacoub.de; dmarc=pass action=none header.from=yacoub.de;
 dkim=pass header.d=yacoub.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yacoub.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L83RKWd4Tu+fE4iOwyTQTi6w80aomN0IutV331ktSeE=;
 b=P5C8yGHlzRJ9f2C4rZnHOur23oSYCExNGWoAdDY3nCjqPDufVQNh4ukaha0Ehgu8IczQLn3yeDk/tvT8AuGwXrV6xrk/O2mTBm/+vvyJTV7HQcouMsuHk/IJY30LeBq7nAn4yTwB7cdph1ip01H7+txtyCiuTeuB4PEFbVNc2CtAN59b5YKJ9vvOSle81od2derpaNWhJLxIkmeJAZ4L+K1S3h57wTTYoOfwITJR52QhXUF5k/wezsu6y2ckcmEH+pN58xB+j4qQJgLOjI6URJQbfK40XmY+eLbgZaq0RAY1t3f7oq7BCq8UxIdZDEA8mkt94B2WxZLCNb1ppAByfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=yacoub.de;
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com (2603:10a6:501:99::13)
 by AM7PR04MB7173.eurprd04.prod.outlook.com (2603:10a6:20b:122::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 22:50:11 +0000
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809]) by MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:50:11 +0000
From: Ramin Moussavi <ramin.moussavi@yacoub.de>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Puranjay Mohan <puranjay@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Richard Cochran <richardcochran@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Nicolas Schichan <nschichan@freebox.fr>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead of using a literal pool
Date: Wed,  2 Dec 2026 23:50:03 +0100
Message-ID: <20261202225004.3902519-1-ramin.moussavi@yacoub.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DN92GN5BC8QR.24JHOM6ZS3X8N@gmail.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0185.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a4::18) To MRWPR04MB12069.eurprd04.prod.outlook.com
 (2603:10a6:501:99::13)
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
X-MS-TrafficTypeDiagnostic: MRWPR04MB12069:EE_|AM7PR04MB7173:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d222feb-c564-4ec1-e616-08df50c69ed7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|6133799003|18002099003|22082099003|261026140227099003|56012099006|11063799006|10067099003|5023799004|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	LqKbZ5ZvYeahwythukjRlLRk4ObfSOU6BBns1ZNU4Tyn/B4Z4GJxrQdpW9AjMYYgJw3gad5esyBhkisoaZsyDWXzkAX8WHCMuo685wRORcNtLG5rlMDnSEpl+qYSj+nCx6rVS9wH9vcMDLL+sKEGvtwQJqzkufulkhpeJG19Zbg1G4GnoZEXyCOblHj2Jo8T6LjnT69K4rBCvWALIPaaNoKYWb4rN54y+sauLkUq23PcJSH5pKV5Faeih6YdbOAvJaqVj9XW7+TexPhxmGPa68bx+DczaSKFTfi2pVM2IPWDaXndhQsxoGd7aZf/7XJFd8sLlyUkZLMIivyDxElIr1OqXpp2m7qxmot3BX4ehDr2UTgzzd6Yhi9T5+MScCscfavviDlmIWUVVaaFVDqCOonc34vrfzGFlTI+Fdy/mnVJOcK1M6V2/+Uavo717DSmq2qbtz18fOwt/6znh+rPohE09A86fTKxMQgMT0Okh+z0z/wW+Kc+HQOWgrBnO5W0nO+R/b5r4ufAgq9L5W3+brCIsLg1fwcPtY9rv5WErFmIvrKJh9raW6CvOeK8at0AhNMbJ9fVwK5CEcU9I6PFqPmWuTVYLvlpp4QnIIqS98d2n54ItY8lJeJGFhfHZTTcfEn4fTox2+tgfoIENWLgXZ7PSJg+gRf/TCNJ7l8vNhQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWPR04MB12069.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(6133799003)(18002099003)(22082099003)(261026140227099003)(56012099006)(11063799006)(10067099003)(5023799004)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8dr5beihT6YczzC2fir9bqK/aoBYkwvkafuA410mD/UiJQ021GCB42vw3cnK?=
 =?us-ascii?Q?zJA2KOYE7LLRYS5W1Fym4LaVLxVJ8hdhj3UiB8dqcWSTe9tYuCFKir+E+/CW?=
 =?us-ascii?Q?Qc8L5s2eVXJCQX7pLfqbfQnLJUZxhe+4Ux2Hl4WKyiHzK57SGHevA/8J3T9L?=
 =?us-ascii?Q?U3OHBboD2eu77ZdiDJAvkBrzMvJZ4vlKeyBNuZ9BoWlJw0a2WaclCBIMOL6h?=
 =?us-ascii?Q?V6/i5sX4uOYBljrah7WTLngUq25mlcezpBZd9jQbOk/IU2TyPyP3kmoAZJTU?=
 =?us-ascii?Q?5iELHD5FipJNmsnsnHRvoA49AWF7/qfjm4fSWMf0yXi0hOm3FBbdVsvLwEFu?=
 =?us-ascii?Q?VUsHdDijM8hlU13N5fMWk/P+cjNXfH03li16Kd1DWOQjMyzL9/rIsNpX3iG8?=
 =?us-ascii?Q?1HPyHGTrRzqNOz5gnM/WSgv3F8TCLYAsRJVZF+tQbMdan8USCOv0bIW5PwJr?=
 =?us-ascii?Q?HrtWUv25JJ9iXG7flKfiS84unBqNdsD+5zLnPJfFVOyLksSvhHxuEtI0ywXe?=
 =?us-ascii?Q?t9rX6UGPk6euE91tMnXxFQCpW0MXfMq0vzNadFPqw1+fxCfFvbxzJvi3KAcr?=
 =?us-ascii?Q?DXVSmVMRXNcCVttfBDnqbA+9yBDgdL8uz3y7js/XJfXAfdcTBqbl57hmq93O?=
 =?us-ascii?Q?quXVg96HnaU/DfteL1j5RlgF7Cs4CuACmO0PbyLKqlC9f2YO8H6WaWunYxuo?=
 =?us-ascii?Q?zWHZa1aidjV2ka3HVcy5/eoB1f0YnWUEhlldpiGj1YUz3EMNI1mxm857v+Di?=
 =?us-ascii?Q?b2gv52CIFxOObUUs9DzYA+HtZyRAm/h4MhOX+xIG1qPop0MTYSymHs5t9pWK?=
 =?us-ascii?Q?epOXv6JGX9h8NFoCmiGawoJApwWdM7D9CDmfayYK+A9Ott4IRGIH2buhoThf?=
 =?us-ascii?Q?nLfWTdy3LLJBrdKtjUD/L0v31qDup9yJOEdpFRX0W/3R0au13NG6C2Gr50RW?=
 =?us-ascii?Q?CqNMyBabA8WHrl18YJdTRXKFxj45/Wom16SRD805vwoGtnrk1+oImUGqZuFo?=
 =?us-ascii?Q?8qRg3ltSzrRRyfwT1c0ddbKHc15AWE8nW+cH3jgy7RpiNANHMKG2JPxo8618?=
 =?us-ascii?Q?O5NlYL/e2x/fnmQrjR4yKIYv6HOOBzK9MUeNf8eM9t4AgDb1ay16Uq929OaY?=
 =?us-ascii?Q?BP9E8S6Q1x6mVyv97O+o8zZcE0s94I9+28/byhl1hfkuh0Q+gFtGg5bNLma3?=
 =?us-ascii?Q?ESdHidtqLniytGRL426h+MYn7dHQEKvt9l7TxjXtnVRc8Uyi4VZCS9ftpTFc?=
 =?us-ascii?Q?YAl09MLc1KpNJ24eyJCIeFiOnAO29kYjlLctSnDQD2lUBy/mkozXtBKscYQu?=
 =?us-ascii?Q?HDY84f+1znfnfL7IQfbrsT0a7wUaTZd4XI3A96St2hmL5k0D8CKJ56zpAvqo?=
 =?us-ascii?Q?Ui0i+cBGw7as9bDtj8n32A/ZIzPCNDVdP7+WxgW5c5WEHFJvKmb+3YZgK4eb?=
 =?us-ascii?Q?uf//YZi3VpSNYPyVyjHkGmJKjjS4F2b59v6qLeAbf9AlsCgTk8vplMN8+VKM?=
 =?us-ascii?Q?/VU05P42uufCnX8kxFYUWJKlSkhyL+OBxOCoYXteUjwTKzPQ9b3bOqMy2NsA?=
 =?us-ascii?Q?T3wqzESfdUVcQHrpIhynVIxJL4eYz6xau7J6RYo8mRbJ/9Pq49HU9fTxN2Wv?=
 =?us-ascii?Q?I4Y0+yiVV8tU8MqECQ1s3eXCCOzGTdoK4/+sPgYZhErmqWIyqyy+gjMRQms2?=
 =?us-ascii?Q?RCzc2h1wqrKoAK+nRXWgPyG8ksJf/xmV7IaG7z412tR43J/XjaplRFKXYNSM?=
 =?us-ascii?Q?UvufdA30Mw=3D=3D?=
X-OriginatorOrg: yacoub.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d222feb-c564-4ec1-e616-08df50c69ed7
X-MS-Exchange-CrossTenant-AuthSource: MRWPR04MB12069.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:50:11.0269
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2e96c4fa-c0f0-4eed-b0b5-8f85f5e8376c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /xjGGuS0rTGsf+4h65GuMzeE1EOIs74PI23LBi7yb7Mq6zeE/KTPlurgZY9wLjql3m7PAt2jVKQ/dGAxVoREi9Eu/TSb98fnvszU4IMc2B4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB7173

> bpf-next doesn't have test_bpf since October. See
> commit 4532e525b286 ("selftests/bpf: Remove the old test_bpf module").

I worded that badly, sorry.  The sequence was:

The patch was written against a 6.12 product kernel and verified there
with the test_bpf module, which that tree still has.  When I ported it to
bpf-next the module was gone, and I could not get the selftests to
cross-build for arm32 at the time, so I restored test_bpf locally and
kept measuring with it.  That is the "test_bpf across several
configurations" I referred to -- my own tree, not bpf-next.  I should
have said so.

I have the selftests cross-building for arm32 now, so from here on I can
test against what bpf-next actually has.

> No arm defconfig sets BPF_JIT, and nothing selects it on arm.
> i.MX6 takes this path only with ARCH_MULTI_V6=y and BPF_JIT=y.

Correct, and my i.MX6 example was too broad.  No arm defconfig builds the
JIT at all, so the path only matters once BPF_JIT is turned on, which is
a product or distro decision rather than a defconfig one.  Mine is such a
kernel: ARMv5 core, BPF_JIT_ALWAYS_ON, and an XDP program that would not
load before this patch because the literal pool could not reach past 4K.
