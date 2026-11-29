Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795994939;
	b=HiBjBsrxztnHREDRICar099VrBjI/g8l7sppD2EeN6c4HiepDyL8jLbi2l/WVGRcFFeX
	 whP7PC7M5cNTrM+SNPSYYIANgy31g06TjQWQ5fdPUOE+KUkycIBGmAGLkAIpDU75oPrdu
	 Fvo3yPyoiB4cY95klRLI+v27dDhfE+KFt3NO5x1WFry3Gi13xJG9BhoomVK7gJlV2eOWm
	 HYfabuOG9HYnOlCeQBDGmdYNPDKWWIrM3DY+N+3eEtzXoQGcI6JVP6QIIrBZjMHl441nl
	 FXQJ/k49YrCZupIff5niai5B/O4qBVs8dltJDCvyxal5UUvvbgLMuSBwXnJx1DxUTzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994939;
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
	bh=j6zNlSr5MSHdONsLRxMyKWwZa5u8EQc9Pbbq0SVmRWg=;
	b=hQyhj8+ROJOkFaBpDrt0CC5xHfqo7vn0KcFoesUi4X8kC0osGwz60hMD03SMPfWo79oU
	 EE3ZGc7/Lc5LTVv25SR+mRmdWjfDYkKtjgge8Pq9jWBna8PnFCRJGoCvD+wWlWXRQET/g
	 /c/Zg/vIgs/YUa21c7MovsxrWFBKho1hwyG/f66fWv420nuBuBSHkKAMQpCcLqPo7TXEY
	 2m+q4RNF01VONCkf7iyPZjxJnhQRoExpccdf+6B5n2Mu3DCFLRxX7DrGZHwqp9YYMK7jW
	 w3Sy9ZnwA66OqFHYuY0cpDY3pMaXI99su6Rq5b0YxkqLk0b5exQ1suTzcSWTp3WuhwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=yacoub.de;
	spf=pass smtp.mailfrom=yacoub.de;
	dkim=pass header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=I3ll6vNw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.135
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023135.outbound.protection.outlook.com [40.107.162.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B15C606A31C;
	Sun, 29 Nov 2026 23:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B15C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yacoub.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yacoub.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yacoub.de header.i=@yacoub.de header.a=rsa-sha256 header.s=selector1 header.b=I3ll6vNw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Wq6cPDYotxW/D8FOjjwIknyR7OcatUgcVAO24TrpNUbJiqMvUutF7U7vpelegl9AFEocbgHczBHgKGE9VPJvFvKxIcqbaPU3E4YUXvQt4canzf63Q/ChY9wDRRVHF2z0Wv4kdRkbFoaqAui4Y1LJDumSAwjojii8VfGL5l6ePzkSGXHXRWYA5bg0NMvr2MgGjGUZhVk4wSIiSSExpnfQMcKugjxo+iWSZQDwbftlcIFz2OpR5HqG09wDhVapFLIv4/8SaSf2oTJcjzCK0MqHJvv0lkfqqUkYhxtQCtYP4jLV9JDVVFKZawgrfjPc767YthZREdPdUsv3HDKW+K2VKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j6zNlSr5MSHdONsLRxMyKWwZa5u8EQc9Pbbq0SVmRWg=;
 b=mwHJ6l2VPDgSiSC4Z8bqiFjDSSl0H1k8srbaCkSA4Q3EOUp+3WW5BjsLska37jE9FtoTzzfNqX1RFNnVPDisyN+SmFj975pezDB7BfgUE11Mn9Fldu20LsEVnrAF1OktKsons6Lw3qeWdoByFFNp5t84E7XeS+eLgywfhLOzWauFnJcjuz7Mxglck0/47DuAHu0Bico0FbNdVJ+uEE5MGwAXk81crXH6jHRFBmZjMkxK6akK0drmwM9FlYshDIbUVE0Sw6pvlc2NBfeuwCGsTYpJmZ96C9pWykXajqqH4qkjEnC2mSGc+/fJ/WleTjX0zdf1E4GINUoHZR1rWa9JUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=yacoub.de; dmarc=pass action=none header.from=yacoub.de;
 dkim=pass header.d=yacoub.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yacoub.de;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j6zNlSr5MSHdONsLRxMyKWwZa5u8EQc9Pbbq0SVmRWg=;
 b=I3ll6vNwwIRLuvOy2sJrHH7xdZVdiNKtMPpKYfvdQzD3RD+UHRueRVB30ePC3pGyg/6mst8rjdxbd3JobuX47gCaUES4AsH7uScSYYo6IRoBLdo81pqoY/ajRueJ81uLGZl1rg7z35dc0f2mgrfeldqR4R8heHEwVdm8siouF69BOA6asIWoc4QJFr4vG5hQm+R/raShiOLt7UKvOv5PQRr7fRNSypBh7SJU2kdxoZ+3pvFV2RP+mN+Ls+xZlKRsFeH4zu9u81hwCwuR4zIq9VypiMX/UIz1ONmA5EfBGSfcl6yBch01zK59cCLOpNh6Dvvce27N/d0ph6pY7B0nCA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=yacoub.de;
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com (2603:10a6:501:99::13)
 by GV1PR04MB10918.eurprd04.prod.outlook.com (2603:10a6:150:207::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 23:28:51 +0000
Received: from MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809]) by MRWPR04MB12069.eurprd04.prod.outlook.com
 ([fe80::37b9:4b72:7864:5809%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 23:28:51 +0000
From: Ramin Moussavi <ramin.moussavi@yacoub.de>
To: Russell King <linux@armlinux.org.uk>,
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
Date: Mon, 30 Nov 2026 00:28:44 +0100
Message-ID: <20261129232844.2693843-1-ramin.moussavi@yacoub.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261122195600.2573516-1-ramin.moussavi@yacoub.de>
References: <20261122195600.2573516-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR0P281CA0086.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:1e::22) To MRWPR04MB12069.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MRWPR04MB12069:EE_|GV1PR04MB10918:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e08275f-bbcb-405d-ccc5-08df4e708696
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	EpiVFxDacTKO7Tl8GtgNLTXtFzsq6FoObM4+QYzKV5jKp5k1XugqXf1LizKiCJl6PQtUO3rnoAlHm/WYuuwkd1CWn9s+ctnwkSkCuhOYO6OpD/LP8Qxpv65sKwzWyYg5oEe/L2oLRnZfti4gar8t7/hJadA7YT9bmkB3MJxb3TZ0wjj7PHEB8ZIEaVHplvYqI9sCFKBOaqA7ddiIQQMy6GpHKoV+rYc1ebGIbkhpkN+HwvA3TSeNr5NShCgFvCofbralQb3y0u2pYA5LtK/RcATrKBTVKfXKI2j6PPYOvyYnviRMMvUOu1bVi1ITvLGYyzu3IwOELfkkD2x/fR27foll4nOvfEplILBhwpdo+WkbpFUyG82Lt++4z2SxYwovqO4ao+JvWFso9yZUK4W2GV/rMc9TXz5SuZggbiSBTsxj3xTUTEkVXhLg+LvbnYK/Za0TrmXYJ2CnsphaGwfIz/y/7ftGmjpjcqBK+5M7B/+i0AiPXqmZ3f7VqidSQvFVSnG2cAwY3/VqbGvWDt9yTjld92qHQ5jCM22um4reAZTD27Gaj2NVmqQ5ccWgZYycnox1OXDjgq7JHjXb2PC9Vpv1PN0qk5OQBVtsJjlLyuWkz5Q9k65mfA4B0SgZ1o1GMM56IkbtBbVZdhbbhlBxOOmQw+4WQeR5vsuIjgzDMSA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MRWPR04MB12069.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?y4DJYYuHda10wdEWcNK09W1uq7eAm5X3IBC3UDeli5JuVJc8dhggbZMzK2WG?=
 =?us-ascii?Q?M3EfTnNgBdroDWeYcKOGI1mi+k79HPV7HHYDJ6k0yc0RlColCYa7Q5f0sTio?=
 =?us-ascii?Q?AMcbRu8Vaw3aETuE9mJvTm+vTprqa4MIJMUYOPeeJjUL3Rr5qL0I7ly8QhJd?=
 =?us-ascii?Q?59lx+mlSDk2NyzAMvdJPE2bhAIK31Q47re3W6nczeIje2tgzu59XMef8mU60?=
 =?us-ascii?Q?DexfmDzuKsFcf8BQZR96x1dUcQGjz+6ne8uSnrJ7U5B+AzLt74Tp1YWFnBYx?=
 =?us-ascii?Q?QCJSOTXJqBiTWHkbpL/yYIxWwPjJUAphfEOA4l8PkByB8DBVqyHaIVDhSZmd?=
 =?us-ascii?Q?rNl0WHuKr3947vU5Y5nKx0+XJjADT2EjicJpeemu3pj4sagmxSLYvoR8nm9s?=
 =?us-ascii?Q?suIhnGVCTWbKGDjbcD4s4NJ9CtbL2CE+RD6TFEOcT0v93qy+kyom9OwIyHLi?=
 =?us-ascii?Q?ODGjJ4tnXVn2ktJz5ytsHnr4JfxEhxA4eqEN7t80hGoyUfJ+w/giAxLcY/b/?=
 =?us-ascii?Q?Tc/0zqbD7mLEcGg++XUiUSh6K3JAqj+eAebVtOqM6CeXr5sUyV4rdgN+kUaP?=
 =?us-ascii?Q?9m7XRkUyqg6n2+XUaFV83tRVRb0jSLghGDSw40nR5lZU7GhtG4ZaXH5wRWhE?=
 =?us-ascii?Q?L4mOD1ma2b9vUR/eck4b0B0BnsVWtJHCbk4nUJhOP+DoaMdNxcQEvjZRj7Ep?=
 =?us-ascii?Q?4H2vdI1S/lfny9KV+/8vNTolUjkQG6AhTNWwFjYRclxvNBzlf0EAzR4QBVL5?=
 =?us-ascii?Q?XexBwEkprclFguRxViqh60DJ5xZBgCanEuOZW17MbOAzUKYr2LlXxgmO9dnX?=
 =?us-ascii?Q?kuJQgNixgQZOMqBpHE75N0B6X15sPTFwB8n65FZG/hoCKs29qZ+ZeT91F5y5?=
 =?us-ascii?Q?yGOZUNjSxip1ig6opiEOJpwnhsXErbVU7mBMtLWapov0ZP39/1a8kOaVOS2o?=
 =?us-ascii?Q?N207ehm0rZ7yeKES3UO1jLNZtwJr2oujpVdZwg4hg6/34lEMmFbsR5upYXV8?=
 =?us-ascii?Q?ZxIKEjxwBk1muDNemIxdGt0TGkB6KQC8uey+AZogFiI6ldvJvAP9n3A2Gp+e?=
 =?us-ascii?Q?6BZ4DTU2CCXT9O7XCAv9tA88B4t05N99RY3ip/1ErYwu+6MfiKAWaA1JpOOM?=
 =?us-ascii?Q?EdbTCf0LVPlVo2/YXu7eyKbB1Z9qZdjWuY6OlsPuH4AMIgMHDSAD9PajFPiO?=
 =?us-ascii?Q?ZAdC0yg+tX147u4/u35ckGXp4sPAAGakmqWFHWdygZO6fq3Zvu8BiS1215Wz?=
 =?us-ascii?Q?gi9nBDu/tOzE8z8tDAeQ0uXCbFOhuxy8rvEQVuUAN5NHC4zZWdtFpiYW8DwS?=
 =?us-ascii?Q?IYvOCZ86IDNxLUX0Iwlu38Vq4bmGw1RB9EW5Y3AXu3iewW8zfBp8gt2X/4dX?=
 =?us-ascii?Q?hl2XAIiHU+bJsrK3s+0dCSzUrbxV/RxQdg4pXg9Z418iCKpfIGzYtTZoa63P?=
 =?us-ascii?Q?BmzupJQCkV09FCuaPNRIXLVxQDv/6IUw03wNEmxuDoJd6cqlRmzRM9LwHmAk?=
 =?us-ascii?Q?1Q1BRqeAIaEFASBHVhwYLHSwLU6+xkWVTiD3SV2P7eMrRPtvJSn7hSgxJBGA?=
 =?us-ascii?Q?hdtYkbju8SjXZLsacdbs70Lv3sUR/Fn8udGhvlL8RQJAehqq6FoBrygktH3E?=
 =?us-ascii?Q?cnOvZXgON6jcIDLz3IxA7u2ffgI5uzE7l1aj3s2b+f4g3U7/GEM7ifXAlF5W?=
 =?us-ascii?Q?6GNudqkCCL/X6AKGEgsS9Naea4ZzK8dBsw4hTVr9lAVRysjqKOEkET79pgo2?=
 =?us-ascii?Q?lMzW+BaoSJGdXaP1raZQRsnStghPeIM=3D?=
X-OriginatorOrg: yacoub.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e08275f-bbcb-405d-ccc5-08df4e708696
X-MS-Exchange-CrossTenant-AuthSource: MRWPR04MB12069.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 23:28:51.3674
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 2e96c4fa-c0f0-4eed-b0b5-8f85f5e8376c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Mt4nLO412D26O74muvMkArFCIEKu93i3gs5GKhkqRY5l4k8J00mUgXzE9RsSYf2JFY7L711ijyVr6Ib+Cj1GCgGavnk8CbO7WrrRT71k3f0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10918

Ping.  v3 has been sitting in patchwork since Nov 22 with no reply, and
it still applies cleanly to bpf-next/master (fcd1857c35eb).

This mail adds the maintainers the CI listed as missing - v1 to v3 went
to the ARM JIT entries only, so netdev@ and most of the bpf reviewers
have not seen it at all.

Dropping the pool costs up to four instructions per hard constant.  I
have a follow-up series that takes that back out of the emitted code -
2.7% smaller over the whole test_bpf suite, up to 28% on individual
programs - but I would rather see this fix go in first.

Thanks,
Ramin
