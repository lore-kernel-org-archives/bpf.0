Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798796739;
	b=S4nGoLEMHX+Cn8m6EMSRf5Xzs0ZWU/bDm0EZUUgcvYlIE9lG6RRLO4EeUwYjtAwO6r1N
	 k4VFLXQkug/TiapjGsxHur2/VKvndEVbHuDi4SzWbRaVMvLNejUiJqxoOvNPbIry62ck7
	 MESMt4u6vDnpwgUXP/8JuEPc38UWhiOxIBxTv/A9kbkabN17pBIG6aLzKkLvsde+xIZhV
	 oc64Uuv708eiF/H0epcif/hYVO1Ht0hclsJeC+B+n8dlZCV8ZEgrNi/YmYsumbA9pnhnr
	 IV/SvopnghZJn/ziFCUvVc21jZLvUicMJnTLpp2Z6KUHUEoFE2Guq7odkqwT4AKke0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796739;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cF440Cf4xibTfIU2cn2KtQ1ZWXMh7rVN5Kr3VgKuUyw=;
	b=0arhaHcW/rk6ZK/z4yDdFALfncnMi0Lr9G0G4aUcySqrGL0twrhZ936Hx7zyXklcrR9V
	 GXTnRC+5ZLPd3ytBFYFazfVUeFadGV+lXqosb8itUeEHFSF3HMdM3goJiahIxnhqt1tRm
	 d/msCQuaUAJsnRKXLrpnfb7Zc2JTQpqGWPOczKq543JoN0iRhUKVHMZkH8MPbHYoszWVI
	 EG0/1aAjzV4P8m3E10h9lhfA3WgqpXY6wlE+YwGqHvXzJqKk/A8IPu5t6iRiFKE3WZwPb
	 P91wOfzpx9qd7NEEdxi0dqPXNV9EJMhAG/bGJM2XDdA99mHfMAf8s7rrYK946b4crmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Voo7eQXD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.87
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013087.outbound.protection.outlook.com [52.103.46.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39BA606A31F;
	Fri,  1 Jan 2027 09:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B39BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Voo7eQXD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WFXL+krYt9fDa5JbGle5bW2kziB1ijY+O31K4KbBqBd4q57L+QKL3zhpJ7cLl4d9l3tdt9GIP7TwONedTSSu8NTTSLdczIod82lSRVKOfiZEusINLhS2wGt5uhqjOAonD5shypCiTQ+MMf2F3ncnODtMQz0V6JFUr4qFX7CCyJqqzV4jDPnkJYXij33ScDJao3FqYhOqPljZu6r80sQ5CkiPah+HvKr+IrnFKMuzP0pJ4wixX/qpmeWTYRGrvqdedotpYQ+oCaUef4PkXrBzVz3JaPFLu4rsywnOag2NaWDXGkpj738zUXQlbyRjzZmjq7hpH6kXrHXSjI8Ou4cQGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cF440Cf4xibTfIU2cn2KtQ1ZWXMh7rVN5Kr3VgKuUyw=;
 b=DwJ1w28dIe/BWscJtmhGK9yC0m1fonuPh3UNCz/X0sxWRZsYIJm5SCUwChjZ2MVAZvcUKtppP6F+5IJUMgaP0BUN2oLIg2bBAR6TDVmHggjHocqYHpbbLggJYG2z6bwhxqHSQFwsJVoabjACxxDeEOtCalXPMWrQ/cNaMTatl+InHz+knQU1u8VhL+EN4ziSySC6+tiG48KiC3qbtlDwhs3nJgPM6NHZgYs+ksXslZ3aiFFWK5ZaEGmoXaw7eV/6PmigtcIRSMX0Qf1yOlP0tmemIh+N/AxfvDX5vNIi6fWCUzExBequnQGnvzJBVEnmUHung79lLbUiMhUjDplbIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cF440Cf4xibTfIU2cn2KtQ1ZWXMh7rVN5Kr3VgKuUyw=;
 b=Voo7eQXD2amFLRvcRTop8LmmkZm1ZV6hVgoYVFfC5c4qp3hYIOIzhlZlKI9ckoj1MSgQgqZ1Mg3c9EPsHK0H1A4SkfM+f35l3vQ9hqBdOSLRWCOIkzfbyf4SnrdQSB6Vb8N7/virxbL7GmMOHL7+AOszoIKI/uyjbfpvKb8XXXMdACt90lHGGonEBuq59LYhjVGUHIWseH2B6h07Yh1WYitJ4vYtbc+HApiItcj0yWLrDYdFZ/oIrANCsN3b1XkjEQU69tfIGdNKHvEVEoVdas2ESJ8f/zObxTsoA4rKurW3CDa7V/JIB/owNXDQUcoiMvpsBM6TQ+dxbVyK59LCoA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by DB4P194MB2678.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan 2027
 09:45:34 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 09:45:34 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
	<horms@kernel.org>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, John
 Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net v2] net: gro: do not inflate truesize of socket-owned
 skbs
Thread-Topic: [PATCH net v2] net: gro: do not inflate truesize of socket-owned
 skbs
Thread-Index: AQHdmdTYfRkk2SBvdUCCotpmCRAIKA==
Date: Fri, 1 Jan 2027 09:45:34 +0000
Message-ID:
 <DU4P194MB2971ABCABA4BA813C26A4312A72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261229-gro-truesize-v2-1-b507997b07dc@jamessawyer.co.uk>
 <179873915018.2435140.7396886698341555945@kernel.org>
In-Reply-To: <179873915018.2435140.7396886698341555945@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|DB4P194MB2678:EE_
x-ms-publictraffictype: Email
client-request-id: f7f9fc59-5057-4018-a9fe-77ba1afd8d5b
request-id: 2ff279ac-668b-4f96-0323-08df67ebfb5b
x-ms-office365-filtering-correlation-id: 2ff279ac-668b-4f96-0323-08df67ebfb5b
x-microsoft-antispam:
 BCL:0;ARA:14566002|261223233016899003|38102599003|31061999003|51005399006|8062599012|8060799015|19110799012|25031999004|37011999003|24121999003|22091999003|15080799012|55001999006|24021099003|25010399006|102099032|3412199025|440099028|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?sR0I3N4PAiZRgp9wrXonsdDuJd8PP4ST9fJfHbuHSsTF4gxw7QVXiBrtgHc4?=
 =?us-ascii?Q?Ash9b5Cq+RYOevAn8RtZZEClTJaEEMA+Q1CVzgyppOrbkYQ9kKWhHPw+SpW0?=
 =?us-ascii?Q?aZZz67pFB8rPgTqxJCSLHZ7xe6BhmDem6uxEhcGAKqvnijAPO8H3yKGviK7C?=
 =?us-ascii?Q?foC7/kzNsQnJHmu9jTlubi+UpEJufjnSmN7zrf8ypzXLmbxGKffx1pGlkig9?=
 =?us-ascii?Q?/At7gHOC6v2iFKTdQKTcWRpTjtpFt8DGJVYLgeygyaqdD5pB0f4T2L3jHc1c?=
 =?us-ascii?Q?JvwINgNuY9YEgITIvsv0kY7bT/lrBC3DzragaHAMj1iX0lWmtMPYlBO0Tofw?=
 =?us-ascii?Q?OXggoADqyPVVGDBYzLsr1uYXzGweuvZ9OuSf1NzrUzyRDEiMzetghr/TQ+9F?=
 =?us-ascii?Q?w2J9gKPLzumHPDJJQrZYrKIdj3S517JnO6vsN2/SwpinXakjgHP//2wjMqka?=
 =?us-ascii?Q?CLujEEC6rxq3IwMtaK+fQGKVBzegfK7oYPDwrbgXciU8fWZKeOkEoEOlhC1S?=
 =?us-ascii?Q?BRu7DEhSxp+WIYfw6T3Wm3pUtNDYM0ftXp4KK8RdmTmNuF0CSTJQBdcP1Mcm?=
 =?us-ascii?Q?ut7kIdbv8+haZWfss9N+VJogCzipIlJxXC32kuCUwlDspv53JbnQ9D02yhap?=
 =?us-ascii?Q?tqiSMRBigJzZJxq0DhMoaHGiQ3Q8vZuAHj1A6B3ATUlov+bvWeeQmlaTFy1L?=
 =?us-ascii?Q?2DlsYrg/g6BD9/lxDuwAxLtR7lqytSUyBb/++VtZFNKDMZgz/WdmrneoJp/a?=
 =?us-ascii?Q?EzqUJ9i8ZK7QEH4ZUMrK1wtsMU/v5OqjTZgMpKqZx5z5KEFfYV8WVWaq5taW?=
 =?us-ascii?Q?EvHqs2UTiw9wNJ6UP8VVMGUDGBqfALrR3sHeENfh/6CKfcfvpjx98aLpmSEI?=
 =?us-ascii?Q?WAURCOzc6qRLbnWyAbon8Plp6z3R3hiFoAZTJp5q+WVrkbtd3c/QYYPKlJN1?=
 =?us-ascii?Q?FaFhFKbLMUAk4q10X093DhxE21BtZxVWvfpL+udwW72cyFNalx6GgfPCkaYe?=
 =?us-ascii?Q?gk8N5nuchey0DYgPl2oo4udw/VmK1LcXbk84U5NwIXjqQQL04USEVvEJrKLR?=
 =?us-ascii?Q?f6ue1dQBJodyS+EKrwR6FUvG2+an4MAwuuGF655wYyGlJrDIe2HE6P7nj5uZ?=
 =?us-ascii?Q?YZwmhitlVhNF?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?h5b/8VRwL8YD8EajNHNPRLkVxoXkf5a8eQ8TKMBR6IqkC1wQuAyFz+7aEJ2S?=
 =?us-ascii?Q?4ArSamjZ5da94JufWV7WhDEKuVkWk0RbF7n6cWa/XITnuYseyN4AI/3/pJvo?=
 =?us-ascii?Q?YGX8Kgt6CP6bGctHbU7YnTkPZ/yNnumNJoQhF8RvnK+f0DSklFDwpcpkWdUC?=
 =?us-ascii?Q?/Fo4zg6lSiNUHKPkqPW2jEvXaf76c4sRACm6Vnr2wTvkpUN8vaFddwarWHTi?=
 =?us-ascii?Q?qFYtsRLWagwQfG9ipvg8lJZyA+FDnGK5W0lkt8TcqizNKcW2KHd7brQu8MLy?=
 =?us-ascii?Q?AQXfzUdeJ+31kSC7gbCZUzVwfE7N19DMPBO49djHPVtgtvMOAecENuIuZFdx?=
 =?us-ascii?Q?nnqDEKAF43VXhEqnJzKF4v9UGEwfnpQ/bi1BD02hWQbKKBtoi6JIUUqQme1x?=
 =?us-ascii?Q?UFjzQHO03OlmZBUA3xEoRrtdDIgxrKAZBD2MflejAuHLFKdb1lifTq96Gw31?=
 =?us-ascii?Q?yTCQX71K6o8uOMnj2sDg/nt/A86FX6Iua3QDx3zKMhD2y2xJpS9X6y1zumBp?=
 =?us-ascii?Q?M4ZyiwAQcdjnddT+TaH2FiO2/vQmYvFaOv8pZm6i8UPUc9p+b1uSVIML9yN7?=
 =?us-ascii?Q?lpBlxVCM9ecu8y78W7CeRcobNONOgMojfA3EeEHyiDwrVMU7HgYReZz4uFen?=
 =?us-ascii?Q?wzPxhnTuwCWRwnTQrD7o6b63DAtZV5edaiycW/JNvgIP1NB7I48drtFV2KyI?=
 =?us-ascii?Q?bvFWuzzYKPOZgZZ17esSFPl6WearcWe23S3kRccnG7CxJApkWndWB0JsyTsr?=
 =?us-ascii?Q?OSQAskM1QY/XIzHavmF3l7jFKFKuHPQcd+zlbFG1QQPDOok0fKTm2UEtx7ZW?=
 =?us-ascii?Q?gJcNjgwdIPHyJGnJYekG1CxJfqPjw5Fwgiyz8E0a1+iIMDylqiWlw3K6rSP/?=
 =?us-ascii?Q?JTo7YOss3Lq6I3yoip26NScaAwu1EwZ5EjuvdWCZRVDtWczIwHKVsD+4vLdS?=
 =?us-ascii?Q?T0TpM9U51AAh01Vbd805q5mH70sa4nXNRf4c6oMaMuHi3aeAXGcLI/d3XiZi?=
 =?us-ascii?Q?wqcO3V9H7NWCS8sa0anrVjDa/QICHQs+5aTpIwMZSpN5qygd7WZ0q+6b3yAy?=
 =?us-ascii?Q?A7sRkzzKFwI0HJMWnAIN7oZZO4usB4/YbZid3HbWLao4sxnwpu2odOqB0aBZ?=
 =?us-ascii?Q?nKW9LDtOT2nzlzO1aw+ehIH1GYraeasHVERQVlwhzl75E/AJ2BQh98f/VSVu?=
 =?us-ascii?Q?hEYDoT4udCBSqi+sstF5MSGwut+8o9IzcRAkmFXqW8ueSJwI/uQ4zpcHoALw?=
 =?us-ascii?Q?5MqSenI2VvW4au4RejdEfHQy0qRskSOsDtb5BbWC96epBN/3DBhbAcCL8+aJ?=
 =?us-ascii?Q?IltJeqg8EgRxT1BZizSlW2YLCwrn5wgllA7JuyKNc3HedI5D8siUEYDiig7j?=
 =?us-ascii?Q?97PwrtBI585/Wbu3spjB3EBtJHlc?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <921BD33CC9F5F34D991019163C3385DC@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ff279ac-668b-4f96-0323-08df67ebfb5b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 09:45:34.1324
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB4P194MB2678

Please don't apply v2. The High issue is correct.

On Thu, 31 Dec 2026 17:45:50 +0000, Sashiko wrote:
> Can the aggregate still end up undercharged when the held packet p, rathe=
r
> than the incoming skb, is the one whose head was enlarged by the GRO head=
er
> pull?

Yes. I ran that train on v2 with KASAN: a packet with a 14 byte linear
part, then one with all headers linear, both with 8192 bytes of IPv6
extension headers and 4096 bytes of data, over veth. The delta < len
warning in skb_try_coalesce() fires in 3 of 3 rounds (delta=3D4736
len=3D8192), the same as without the patch.

Charging the head growth to the socket where GRO pulls the headers, in
skb_gro_header_slow() and the two pskb_may_pull() calls in gro.c, avoids
the warning in all my cases. That includes the single packet that v2
didn't cover. I have only tested AF_PACKET over veth with TCP over IPv6
so far. I will test more paths before I send a v3.

I will also take the numbers in the changelog again on the current tree.

An LLM was used to help with the tests and this reply.

pw-bot: cr

James
