Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796050403;
	b=q956DAQhTWMdSgc36VZWn8JHHVHq5pv4N+UnmjsfN9M7C1qXQOybVBe9hyE1+pXOsPRm
	 o1icl0RJQro7DXvyQD+muPKu4pU/9QrtbkOynx6kDv3WYy2v8wvaUw+PHqcg+whuMkw3r
	 G3qAd37jguarYb4ggdo5PhlVA7DWl4e9KjwB6suSsLHAWgv7IqCWahE7/3vo4iCVYJ5lR
	 exnlrykDP7A0+e4WpiSs9CIjXMyB9qx6ea11t7aqyzBRrbMN0OEkQ6VPMlDFdQsZEfmiU
	 8BYkA07/4dzCLmv2mQro1NSONsjcD/tF8KxA/uf/TfWjgVwFbh+Y8iAQcjk3Uuo2eVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050403;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=i4tK5YDt0bBQPJb81f/y4Ix9LUAxGZI3M79O949xqVE=;
	b=j9aNd7HfVaqB2d5ezOJd3bTY/4vC9y00MpzRun5UQ4PBtvyXqSeCo03Gt+KJTgN5GKh/
	 3c0CUjww3NMrX598E79Q7ATmDVjrTvookIgB87dxiZ3ofhwUm7E0XDTPV52mnh0Bc9WeL
	 nEeN3P2SMZuuT06eGQuKoCWvH8A4JC8LUQrv1/95Ffq1zzbSuwiBElrBj/Q2FPk+KyBtf
	 lWhStwOGVGn/YZmNm7nWi13WLbaYvZa7a9YnTshEogElI2wkPU+N7klIuU+lVoqq4fmq8
	 B7sRKWOvlCVqJLZpopN+LOlVHnW6JQqtcUvzg1pyD7pT/3BPP33YXRSkQGJOoG5h3kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OIaRTqGr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.8
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013008.outbound.protection.outlook.com [52.103.33.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2156A606A31C;
	Mon, 30 Nov 2026 14:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2156A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OIaRTqGr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=olfhNbK2QuRHPuXzhUZ2CSDewB3ecaU07UnzsKtjFyV/9b8sh9bzdU8TYzxdFhCfRYrQ3gG6Uf9vW3jL0UtXWFTiWYK7RrtTzXW1Q5mSBqGZjp2kuhKrbfB7UVYil9tnvhxx9WYtQxEUBHb4tNNO14izPNkhN4Ek8e8CzHgStxr3SB26m2YUqtxCAb4dfEIkN/aZko9yuE5XgLXQn+CT8BUvUICPd5elpwSzHFi2STw0RMO52TaDfily+QUNNZAB5kjFE/Oz9/my2sCYA3ihWjhRUGxISJ5swah1ovJdyvBgGEjY7iC5Q2lo10evwhWAHRiMaXKVepoiLQadKsLxPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i4tK5YDt0bBQPJb81f/y4Ix9LUAxGZI3M79O949xqVE=;
 b=Yk+ffRssv32XEURB6/F0Rh2EZaLrWiY0ErQZGeO3aJtQTxE7EpGsCDuJUi7EGVrIpUKSs1OJBspJ9oEqwrFuO+XfEtAx3PrK4BBvQVxdeWGisW+1RhLdowgv0jUUivCVNjBvXdLhR42mVb9WTt/frkUcq+k35qlXoZl6gH7YsAzpmgFcLMc90uvif6fxxCq8hidqeKuzAILvqo9Lrx6AfMLY+yNMZY9f5WCkFs3tWvZS7nJWQuZhwkFVT3wwkD/jx7XOLM8OBVz/+ZesnBzkH2zQ0s3OccHgKCyweG8Ddl+P5vFHe+OEhY5TQlxccmTlEeveWE5PGlh6RwEQ5ZIDEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i4tK5YDt0bBQPJb81f/y4Ix9LUAxGZI3M79O949xqVE=;
 b=OIaRTqGrEIqpoDiI5AezsRlqUmA8Hg8sZauBtQCHGxXS6f+stsshRaKtYXWkV90CGPLOJ5ZR3Z/8BzK7jr+SJ4qw1dkuwbaQeYeayUXzSwl0eWiQQdwub1gQhOq+sOSxSoUp2MIpYBQeD9gVT6jFX3m8dVLs0IT3Xpwf9uAJl/BlabPBer/FAWfFhiD/6jHslvzDjBC3bm8WT1Yy5cowoEv8+P3LYmdQ4tGYcnxSu2+NEdsHYDOSlgvE6gKi0F3GjLrw1ah3VjQLN4Rs2PIklrFydGYwB3OHYDpvI8kNzdzCo/T2lHMyWxhpD6l7zmZhZtaCluSx8IyJ9XhwDPlZkg==
Received: from BESPR02MB12296.eurprd02.prod.outlook.com (2603:10a6:b10:fe::6)
 by PR3PR02MB6204.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 30 Nov
 2026 14:53:19 +0000
Received: from BESPR02MB12296.eurprd02.prod.outlook.com
 ([fe80::8c6b:a501:2866:86db]) by BESPR02MB12296.eurprd02.prod.outlook.com
 ([fe80::8c6b:a501:2866:86db%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:53:19 +0000
From: Guillaume Laporte <glapt.pro@outlook.com>
To: Leon Hwang <leon.hwang@linux.dev>, Vincent Thiberville
	<vincent@harfanglab.fr>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH linux-6.12.y 0/4] bpf: Fix interpreter-unsupported insns
Thread-Topic: [PATCH linux-6.12.y 0/4] bpf: Fix interpreter-unsupported insns
Thread-Index: AQHdfbt4qmMT9ZcwlUuY7Lz1G/GdHrdGtS1e
Date: Mon, 30 Nov 2026 14:53:19 +0000
Message-ID:
 <BESPR02MB12296EC26D58ED88D01C0E22DF14E2@BESPR02MB12296.eurprd02.prod.outlook.com>
References: <20261126153002.162337-1-leon.hwang@linux.dev>
 <a3f3f62b-7642-423f-ab86-9faf6bbc0ffd@linux.dev>
In-Reply-To: <a3f3f62b-7642-423f-ab86-9faf6bbc0ffd@linux.dev>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-traffictypediagnostic: BESPR02MB12296:EE_|PR3PR02MB6204:EE_
x-ms-publictraffictype: Email
client-request-id: bdd4f74d-3f3c-4d23-ab6c-b15860102d50
request-id: 62b04d1c-7964-4fc9-11f0-08df4ef1ac1e
x-ms-office365-filtering-correlation-id: 62b04d1c-7964-4fc9-11f0-08df4ef1ac1e
x-microsoft-antispam:
 BCL:0;ARA:14566002|19101099003|8062599012|19110799012|8060799015|31061999003|22121099003|4140399003|25010399006|15030799006|39105399006|24121999003|22091999003|15080799012|40105399003|26121999007|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?wMy7+ExQULlSSPoFDybTTltNZW0VymhszG8Yu2fRAfRAGMwxfdOC6FC2Yf?=
 =?iso-8859-1?Q?Nyz9b+Vovsu0LsX4uJx64KJsDT5x9t+oWF+J9V+LcmyjGNNdbA0A7pZ+pt?=
 =?iso-8859-1?Q?TZidfClEcd6aQvxAW57uNwhLJYC3V6Ya4zwwVmQ+fnhgj5U4oc1dIYIkbr?=
 =?iso-8859-1?Q?Fx13+vHdiSJG5YheyzX0brpETXfgPjBZ3CgORtLDXn2MjATuH12VXFrS1g?=
 =?iso-8859-1?Q?+Vtliv47nbRj7caIriCtFWAnyce3Bzc7rBtjvO2oq0D3wHe2ouhCiLO0Kz?=
 =?iso-8859-1?Q?CLiipnYD3ul3xcM99mdjHxJg8Mu8A50q0ISl8oGALESIVNu3dGKaxNGoli?=
 =?iso-8859-1?Q?AYT9GOLu5nhCKVSTAKf6Sz7PTjpDXpmfQN5MZTPO3JVimxnJ1q2f9B8QUo?=
 =?iso-8859-1?Q?xEdvd+5JKkWcBM1FJE7qC0QxmJJik43rxr8KU3mf/yPKzwrrYuwfqerIzu?=
 =?iso-8859-1?Q?dg6EU0KSQ3y6YtbQNfSlsBymIrrzdAz7B7ubbjGoh9q3eKZHmYavdau7dY?=
 =?iso-8859-1?Q?gL/eYZaRmWzIccayZxoNDIsvsw8hswKO/ceNlQQm7hpZtnNBfhv4LBhYCt?=
 =?iso-8859-1?Q?51vbeNA+JVQRbxbNS6vfSBvmRppK3zxUOw/Osr+Uzxwlho4yMYSk5Qk+C+?=
 =?iso-8859-1?Q?/HY2ODarWQxUrahL64DsUGhy3eoJVFg48TI91xonYoTowTvw7ylmwmdEQ/?=
 =?iso-8859-1?Q?/gYyZADVsCLHj0MuwxCYy+5ct4JFnm3iR0WhZPwKsMHwS5bzwliERwZR7g?=
 =?iso-8859-1?Q?qlEuabYCED8sxZvkE7UzEAaG9s7+a/qJIkL3q08goLJqpcDq660Jj3KmAz?=
 =?iso-8859-1?Q?i6bIUd0xsdTyFHAoi7i1JyS/CoMhzjpPg9gSDooWkqHZmNTz1dLk4HL+P6?=
 =?iso-8859-1?Q?ZXNlsH4FiC1Z+rH6Hm+Rp769QYYvWHqLd/OJIF5IonqDRZEIr41CkxwzGN?=
 =?iso-8859-1?Q?/Hp2hFxzJQ3PPUWD0lcPpk1pKCjeoEXO8flt/G+QO59KXzWWD2sTbhd2zm?=
 =?iso-8859-1?Q?ZiJZ91SHmEgZjZdtVmhw47ZAf51bePx+lkIP2O1/JZYiMbmEIY2KtKLXgn?=
 =?iso-8859-1?Q?O7BBfXEcn4vV4K7jMx9LwBctUhhOMhwwfdPljWuGj4kAJ6WqxFtmH0DzZ8?=
 =?iso-8859-1?Q?gvAHSR0FKrW7wLNps0Qy51DkzliEw=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?2EwHxt6OcmpgXfimFeSVEAGsZi/ok13RlGp5Gp35ng7nM3EmJyK8D62Yzt?=
 =?iso-8859-1?Q?0WeS8KwZyB/tryVlrLiMzDz2pysOneVdcokxPxbGoxgXiytq8XU83tvlmf?=
 =?iso-8859-1?Q?A/J5NtrDA0290Ol9DneH0RQQJN90bLsT0Uzy8Jd8WTQ2nkNihc1GtLJJLH?=
 =?iso-8859-1?Q?2cb/KRg+M6B3Oa+NKFLI06FUaoHcCyPF1A/DoHgBv/2a6eIQ3oY7DZnLEg?=
 =?iso-8859-1?Q?T4bXL5NXbmr1ADWLII/Po6fOu2m5KQr/6cJPLNF9+ZGcBUFg4nYV/xHtDq?=
 =?iso-8859-1?Q?Z8YKq8twgrnyJEJoI8uPwz8Pf0PBXmwB3Bb2EjhQcO52HBEca3hGNJmGEF?=
 =?iso-8859-1?Q?Kt1R0qXn7JQSkgclG/fR+vM/LEQwx0tbF2WNT0zuJal0KkEwutlqOo3+is?=
 =?iso-8859-1?Q?x6aH/THC1AYErEZOZrBkeI7BejhJBG3kJP4tYob2du5JRmTu/qbrclzfBZ?=
 =?iso-8859-1?Q?6YfJfkiDaQsQgBN1A+5x1A/ghNT7OYbRUfm70DS48TZfaNJaO4yiWWxo58?=
 =?iso-8859-1?Q?gHOriXTOQzIuKDZffKJnm/mgmB0VKnqftvzts/+vX0C031QaWxPxunK+pS?=
 =?iso-8859-1?Q?slTTv4pXARljky60HigE1623Iocm/uVbzez79VsqJ4TxDR3N19R8jFsB+8?=
 =?iso-8859-1?Q?GCzZm7wykMj/DSlcdeB2gQPRnQZ6wcTe7G4D7HevA6vG4lVom4m/8HykOt?=
 =?iso-8859-1?Q?9azarI7YtBVntpXUU+t8BRqVlcs6xq8p7mIWTaeWpJSPwKsRsb5JwE7+To?=
 =?iso-8859-1?Q?44nJTUlaTAV8IWRuKlmSbAC+h+lb8VInHF4pXeKdBTB0zRR2srcJV14byu?=
 =?iso-8859-1?Q?y5YZx+3bfuAx5yM/VsxBC9y+jl4BJ7LZXWUwg558G7sfjN1AziI207MHlz?=
 =?iso-8859-1?Q?+bnRH3G7WJv17gEjOhM9XjRbh95wXhD7HUBqDEsgiXWzFTl7Up1mKPcyve?=
 =?iso-8859-1?Q?1w0S3iL+4JQCKvpH1eN8zRFzY1B0or+kwxsbc/J4h1Ko4iSt0ri3ZkaGGR?=
 =?iso-8859-1?Q?Tg6Tsi8gClG3160nJpd3wtRdlIvvfsVrD4zH0fbiwWYqaYjEAzawL3X5iy?=
 =?iso-8859-1?Q?igHi0ZvVr2nHmltF302uZFT8kG8hgkcLlQqhnFBVG1sLcImDpRDxi3whAI?=
 =?iso-8859-1?Q?ORWhi21UaQRDJgBPuhHsOHJklKgbtxCBaBaGm6mth5dG3umLJ9AvKL8dSd?=
 =?iso-8859-1?Q?qOwGKL3gLnkmafMZeRCtNAk/TC1w5RXxQ8z1ZxTpULEsQ0AahuvulNWNXf?=
 =?iso-8859-1?Q?zB0a2ErC5rf3zVshWNQCaCBsKfT2cYnwAoVXkhyqDv75yPHxoULliy9Ba2?=
 =?iso-8859-1?Q?82OTfF4KYcUytj0iajRcrHeKIhqwPYIrHW1StdHkad5AtA0usbWhxqdi7l?=
 =?iso-8859-1?Q?8WMSVKi1dJdBrYTQVuIhsM8RUw5aHXweLOdXg9ynENVLDKIhWQYyI=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-MS-Exchange-CrossTenant-AuthSource: BESPR02MB12296.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 62b04d1c-7964-4fc9-11f0-08df4ef1ac1e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 14:53:19.1071
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR02MB6204

On 26/11/2026 16:33, Leon Hwang wrote:=0A=
> cc Guillaume and Vincent.=0A=
=0A=
Thanks a lot for the backports.=0A=
=0A=
> Guillaume, please test them.=0A=
=0A=
I applied the 6.12.y and 6.18.y series on top of v6.12.120 and v6.18.66=0A=
respectively, and tested them on x86-64 with Debian's config=0A=
(CONFIG_BPF_JIT_ALWAYS_ON not set). The results are the same on both=0A=
kernels:=0A=
=0A=
- with net.core.bpf_jit_harden=3D2, the reproducer's program is now=0A=
  rejected at load time with -ENOTSUPP, as expected, instead of=0A=
  crashing the kernel;=0A=
- with net.core.bpf_jit_harden=3D0, it is JIT compiled and loads as=0A=
  before;=0A=
- with net.core.bpf_jit_enable=3D0, it loads and runs in the interpreter=0A=
  without any issue.=0A=
=0A=
As this thread is about the 6.12.y series, please let me know if I=0A=
should also reply to the 6.18.y one.=0A=
=0A=
Tested-by: Guillaume Laporte <glapt.pro@outlook.com>=0A=
=0A=
Thanks,=0A=
=0A=
Guillaume Laporte=
