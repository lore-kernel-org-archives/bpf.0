Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.135.90.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389357;
	b=lcrRJBbKi3d9AaOcLrhXr1kNBk57MrzYEp5FPmcsnoMLxRbfUjAgoaf81kBsCIasvECB
	 MK/j5xfMmHD5gbYv2wlqZu8AwVHlbCHlrXSB84tznsk9Ndn4v645SLDWljwsKBsa4X4x6
	 ZPxAz5Yez/k81KAiOak6VQT7unJyRsXDnTQB+2YTyZ3tFpo/ieL15RAJWZiwN5+OSioB4
	 Kn7/x0/jf+1avP+vwcaV8ASNRaWLyRRyWFXxhRvb/3tnWLeTJdOJcpywucEkHalh3geZp
	 9DnnO8C5WyobYXzQuyvz5VPmFLueRrbIOJi7UZLKSTzXViWBjEKaTa7GFIMywIvd87w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389357;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-ovh-corplimit-skip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=6uOcgpjgJvtA6ZUSOrT67gGyVoH/jVOIQNoQF+3/+I8=;
	b=XI2T0ZLz8yT7XLBCcsxgsqwQrxC7xp8blq6s9GMxb+ClrtzmNL+xfu7Cljl4folrmNEI
	 szr2q0QWrWaBGx+OiFmrHuRyuv8t2Or6xbfwEIHeqiO92/hALmbN/0EdGpnhjALn2wWsr
	 t1m0Br8Td7HZnfDrLpaXo73U/G3i6lJpAYJeZB6Od8yIq3JJpvOkJE2bwcw2ZSvMb2wPq
	 BcAMP/dXuWu+ojdcqR03HMNNZz092xq16WOB4m4RytR9MWEul3SYs/3Pu2mE6bGSi4NeA
	 AOau8ZtKBS0UWpRXu/4S3LulrxdoE3nEIO+rinMMQw+Ao14YHEYptCo5sudR92XI/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ovhcloud.com;
	spf=pass smtp.mailfrom=ovhcloud.com;
	dkim=pass header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=XT8gUdpE;
	arc=none smtp.remote-ip=5.135.90.178
Received: from 1.mo15.mail-out.ovh.net (1.mo15.mail-out.ovh.net [5.135.90.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E84606A32C;
	Fri,  4 Dec 2026 13:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52E84606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ovhcloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ovhcloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ovhcloud.com header.i=@ovhcloud.com header.a=rsa-sha256 header.s=mailout header.b=XT8gUdpE
Received: from DAGFR11EX3.OVH.local (unknown [10.109.231.203])
	by mo15.mail-out.ovh.net (Postfix) with ESMTPS id 4jgs8y3tq9z3xfW;
	Fri,  4 Dec 2026 13:02:26 +0000 (UTC)
Received: from DAGFR11EX2.OVH.local (172.16.2.112) by DAGFR11EX3.OVH.local
 (172.16.2.113) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 14:02:25 +0100
Received: from DAGFR11EX2.OVH.local ([fe80::5941:bba3:e8f1:7fd2]) by
 DAGFR11EX2.OVH.local ([fe80::5941:bba3:e8f1:7fd2%8]) with mapi id
 15.02.2562.057; Fri, 4 Dec 2026 14:02:25 +0100
From: Nathan Malo <nathan.malo@ovhcloud.com>
To: "jiayuan.chen@linux.dev" <jiayuan.chen@linux.dev>
CC: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman
	<eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
	<emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, "John
 Fastabend" <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Willem de
 Bruijn" <willemb@google.com>, Simon Horman <horms@kernel.org>, David Ahern
	<dsahern@gmail.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>
Subject: Re: [PATCH bpf] bpf: Fix stale skb->csum in bpf_redirect_neigh()
Thread-Topic: [PATCH bpf] bpf: Fix stale skb->csum in bpf_redirect_neigh()
Thread-Index: AQHdg9pFn4p6wczVQ0qFjbbHcsQsTbdMz9ys
Date: Fri, 4 Dec 2026 13:02:25 +0000
Message-ID: <cd5c562452b44d98936b22c561cdd762@ovhcloud.com>
References: <20261204102812.36739-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261204102812.36739-1-jiayuan.chen@linux.dev>
Accept-Language: en-150, fr-FR, en-US
Content-Language: aa
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ovh-corplimit-skip: true
Content-Type: text/plain; charset="us-ascii"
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
x-ovh-tracer-id: 13394549718611053904
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFgR9K0a+VnCGAcxosVRDqmEPIyi504cdwawVL/5ZgGOwswsyQJo+quXiyBYziiUWh0WQel/WkyXWlkNQCdF+v/om26tG+IIGIS8FCiTNO0HQe1l75L10+FptuZtKLdhqtrO5upFDzaTWQP0ukwqLLht685EqfWOkVYSw6GDRObzJqw84Gua1Qw6SW3wBQ+LQhzZrcXpzrU0XCzEVDsq9yBFbyipZopNN88L8qFQXvffdL9zQdoGjvLNX0etLQtfNssRIFG6ESsvNQJofAaGCrbUykIzrOyzatW4qybchntgd0SKDyLyi47hXoLS0QIfpj4WVFErJzfEzYLsv2+bH1yDtKlLIb6lebzJnoYERu2bJU8YIcltKY2XDpkmjQpNh8IEZaNdW5jefH2v97vj4pNx+2GIFlS7pMNSpk8c81O1O9gjpxd+j4JrU9XAUBzl1UVhYPtpxTNJV9W0BpuJTddT2t34iOAkW2nVMiopf+88XH4Ptd2Un4oYNWEGYE9pMZVc5GdGxgAzGVCbIWLM/T6ZQ0BMrgNSoAB+UrpZ9fHeE5bzyu0Q+ZWajXly+K54QIEU8t6YRCzaVsSIPwYOIhxy2rcd1o7fzUqUEGyqaUPv3gm0DRWAlJo8K3KLANWOnep0aVrptVIKuuxiQ3uSkb7g5NfQCIoPud/TJItjHE7cg
DKIM-Signature: a=rsa-sha256; bh=6uOcgpjgJvtA6ZUSOrT67gGyVoH/jVOIQNoQF+3/+I8=;
 c=relaxed/relaxed; d=ovhcloud.com; h=From; s=mailout; t=1796389347; v=1;
 b=XT8gUdpEvtCwMl7GHZliv9aRwi7qmk6B2kaim/xxPWlxE7G6ukasULjYDCZHvnvFi/CQ24cc
 dcpDsNWdG65+lUhg6akspOkAHc4MxjQBJjqsJX9iCBG4LwKQyowxKk0bVkdSQWlmRx+dUNR0SgK
 zrRfn9CGxufFUj5M+PYVmDHU=

On Fri, 4 Dec 2026 at 11:28, Jiayuan Chen wrote:

> Nathan Malo reported a "hw csum failure" splat on a veth peer when a
> tc ingress program redirects packets from a NIC with
> bpf_redirect_neigh().

Thanks for the fix.

Tested on vanilla 6.18.64 with the reproducer from my report (mlx5,
tc ingress bpf_redirect_neigh() to a veth): the "hw csum failure"
no longer shows up on the veth peer.

Tested-by: Nathan Malo <nathan.malo@ovhcloud.com>=
