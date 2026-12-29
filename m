Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571207;
	b=dk5DhlY0j09u7E4S3Mm4Ty5i+0FRs01guDC8eklqfYZCdSbC2chV3bZDERJdjaj4NOug
	 U9qfcxnaJ5pXTEH+vZqgCG/eeC8EdU+qCHyq6n5RFG1/5TFKe1zLN9APSXmYYju52wcPN
	 n3VgcYlvDUSmM37TLEqF4LByLScC3KDFgl73SlLk67jM3gitw+X2l7hWaSWj9ybJIrwwS
	 ksm41bM4oS8NgbmczYj3DP+XDfGRIJqFejphsudSD/B1dNxzSdI0eVNbPWbDJuP1yDANw
	 qI4IVFCtD5i0G8toCYbtkI86xX8rerIFfnAb+9B1/Uqir7MbLDa+Ofu9b0SQQMALcIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571207;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=+IWMwlZRXG4sO8/5z2yUVx2BYDktUcNsyUGPw5nexcU=;
	b=XJu+dye3LliCQo8wQvk5FgE2XYAAj9MjccLsX64huqqzasfWtBE71A30QsAJ6bccWAW2
	 1hamDkxy5frJBuOAoOC646cdNkwhBMF7ctv4kCUSmMkfe5Hggw6kPBwPCXNY3Z1dbBW/H
	 VFTr+yuADYHscnlvqBw0Y1+mbpppcswN+aT2RuiZuRDgawjE15jVfsG9S7DYOSZgZCbS5
	 IrWgr0LMKlmgdDgyDHW85/zlEYcTUjhNIwCVatH+sxMfw7OszI/OowEKz+W2ajVkMuXdn
	 rnqHMlzl6hTzF48rUyitnN6JrmWDOE4UjWJ4d6kfnCaKt76ERWtc3tVw9xA53ea+s6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=L7B4vbB4;
	arc=none smtp.remote-ip=136.175.108.208
Received: from mail-108-mta208.mxroute.com (mail-108-mta208.mxroute.com [136.175.108.208])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DBD606A684
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 19:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DBD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=L7B4vbB4
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta208.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c3327df7000b42b.01d
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 19:06:35 +0000
X-Zone-Loop: 65b5e3543ecaf4de3868ca054b1f6a1778fee9b0ccbc
Received: by filter007.mxroute.com (Postfix) id 4jzN3b1hJxzWZpn;
	Tue, 29 Dec 2026 19:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=+IWMwlZRXG4sO8/5z2yUVx2BYDktUcNsyUGPw5nexcU=; b=L7B4vb
	B4z91XKjm7xSEdazgnpHIyr5gZJeJI5ZHmFRZoAitm7crHcFr0LCwOycC1VLPleeo3wJuyKaz3ZcL
	jH1mcYWEWoJt54gLrDDRfCYn2dK9ZkFJPrdYP/77xtxtFxOhyveKtWBeS8b32lEb9Z+vA8AQ6mBzI
	VUfZHk0xD2Nn/qsCeUAjBQyGsRO658AeXXzFgyMMkUdmiZ9AiQpqp8Q8A/r4lt9MJjnaW4UFf+AEq
	RdEtWL4wDWcFrgoPTzWDvVYgfCVytpoVhwNWaxwH6CTlIyB7kLfUF7LxPnjn/O2Ozh9SKK96tjH5F
	T0/Mjv+8flsZMgASUfWFZHNKndkQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xicWn-000000084Nn-1GpG;
	Tue, 29 Dec 2026 20:06:33 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	Toshiaki Makita <toshiaki.makita1@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 3/4] veth: turn off the peer's checksum offload while XDP is attached
Date: Tue, 29 Dec 2026 20:06:17 +0100
Message-ID: <20261229190618.1144434-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-4-valentin@devling.xyz> <0135039f-8bd9-4db4-b5eb-52a062254fb6@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: valentin@devling.xyz

On Tue, 29 Dec 2026 09:27:13 -0800, Mohsin Bashir wrote:
> I was wondering that the software cost (as you noted) may be too high
> for certain use-cases which may work fine without this fix such as
> XDP_PASS. Should this patch be sent as RFC?

Hi Mohsin,

True, a program that only returns XDP_PASS works today and just gets
slower. But with XDP_TX or XDP_REDIRECT these packets are dropped, TCP
doesn't even connect! And if the program removes an outer header before
XDP_PASS, a wrong inner checksum can be accepted. veth can't know the
verdict when the peer sends, so the patch does it for every program.

The other way is to complete the checksum in veth, just before the program
runs. With XDP_PASS in a KVM guest, compared to net:

                          this patch    in veth
  sendfile(), MTU 1500       -41%         -16%
  sendfile(), MTU 9000       -32%         -13%
  send(), MTU 1500            -3%         -11%
  send(), MTU 9000           -16%         -18%

send() gets a bit slower, but the worst case is much better. I'm happy to
switch to that one, or to resend as RFC if the maintainers prefer. What do
you think?

Valentin
