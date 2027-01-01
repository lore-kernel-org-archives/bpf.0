Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798770441;
	b=gdHoaQH0JzgSqUCB/ahPnytoFhpkHkvZFQuxsFklo3ZtZ29JmvTtzZYrmGhIBAS+EARG
	 3f18z3TPo+YMGTXM4Weho1GXlYjomDeWTsvV3zaIszRZ46W2PKaNqrr8ja+7CPpfyVkyo
	 V3b566pwLilIpBHY1HDS/+UjCs+GPoyi6AbZWqFWoSQa+bW6CxDQRhsphTPDQL6ENJnnN
	 B3uAILLwBTMK9no6R6FQxy38BFLt6VZiOEbp0obqGVi8Y+UkogcoDCZiWa5bh3Qwm3O3m
	 XvtJlWHrHlNDLxUi0gIK+wpZvFelP4QyalNMb4U7aAiW8CHzCUbbnTDm0wecxO4t69A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798770441;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=YUIczIv3L0EKFOb9pUk9aLI8bdGAbuY7qFVySgO87Ug=;
	b=JtmWAsnBll3NzdYXr8vTb4hLgnB55bp+vWiUQB0Ta4CxfRETPcc2itEx5k4Akt6pl9Mu
	 HtJ03HYYW3xn8UW/A2V0C1y6jBimviS/JTPEDv3xTfDmov8am/QBoIAV32WM+20psWC0+
	 N0/lTtgZZIf6slc79SlJgn4t+N48v1ny6oSkB3GpwugS+OGIshVVriYWUDD1npKHkFhvf
	 CCejhTPz/hK8qaLKRG/6tbTp4VJklc454bUjBOLwfhrUYBpeLYImXPYWSfHS54npaUzVu
	 aO7ymKXBSZoi+WED44aAdlmcpo4FcqlIe+ULk3lPCuxmj91CB1SXdAaE7bH1YwQ2NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=U9jts8ke;
	arc=none smtp.remote-ip=136.175.108.15
Received: from mail-108-mta15.mxroute.com (mail-108-mta15.mxroute.com [136.175.108.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B879606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 02:27:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B879606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=U9jts8ke
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta15.mxroute.com (ZoneMTA) with ESMTPSA id 1a2cf129df5000b42b.01e
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 01 Jan 2027 02:27:13 +0000
X-Zone-Loop: ede1cef625374095a6223b9df94a3190ac355776c2d0
Received: by filter007.mxroute.com (Postfix) id 4k0nl23KSWzWZgj;
	Fri, 01 Jan 2027 02:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=YUIczIv3L0EKFOb9pUk9aLI8bdGAbuY7qFVySgO87Ug=; b=U9jts8
	kerZIGNj246UpXbJF3qz7e2+z6zkqwConHm/6LRHxm0WfivReP1EQ4Q4oaD2oJlhM1siZ0FXviF9Z
	IMbYRIqbjSmQu3mNoB16RxafeCSxkXx5xppaOyRCkLCBSgbIog9fBpWekQqcoh6uys52d2eOXZpg+
	XovClmCDyb00/oFJdnYE+GCu8+PPQsrMS/t6t0s1dxCSbrJdNV/E3YV1jXxrUfRoZh30FSix5vd6C
	UQEK9RP/1ugzBgv17/uw+EnBcbWrRxkpKap6zNZU6ydk5ynI4xjnSL50rLTGJBKNYHLeIxFt/oNyn
	Gz9SIjLjId8IpKtB3voWjlWz1mXg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xjSMG-00000000934-2NyV;
	Fri, 01 Jan 2027 03:27:08 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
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
	linux-kselftest@vger.kernel.org,
	Slawomir Stepien <sst@poczta.fm>
Subject: Re: [PATCH net 1/4] veth: reset a verified checksum when XDP changes the header length
Date: Fri,  1 Jan 2027 03:26:37 +0100
Message-ID: <20270101022639.2678081-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179871381972.2435140.1568587232622044105@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-2-valentin@devling.xyz> <179871381972.2435140.1568587232622044105@kernel.org>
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

On Thu, 31 Dec 2026 10:43:39 +0000, netdev-bot+sashiko@kernel.org wrote:
> Is the net movement of xdp->data enough to detect a removed outer header in
> veth_xdp_rcv_skb() (drivers/net/veth.c)?

Hi all,

No. I'd mentioned same-length replacements but missed copying the
inner packet over the outer header and trimming the tail. Thanks!

In v2 I reset CHECKSUM_UNNECESSARY on every XDP_PASS on the skb
path and clear CHECKSUM_COMPLETE as promised [1]. A KUnit stub
checked both with unchanged packets, in-place edits and tail trims.

> Could the changelog mention this cost and the missing opt-out, given that the
> Fixes: tag makes a backport likely?

Yes. Even popping a VLAN tag can cost another checksum calculation.
XDP has no opt-out. I'll add both points.

Slawomir's v11 patch 4/6 [2] fixes the page_pool issue.

[1] https://lore.kernel.org/netdev/20261229190551.1142264-1-valentin@devling.xyz/
[2] https://lore.kernel.org/netdev/20261229094117.425334-5-sst@poczta.fm/

Valentin
