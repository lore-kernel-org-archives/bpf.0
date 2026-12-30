Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594353;
	b=2epIrBqMZRUh2Se1I8jam0psB5O1vDbbNGQM6cKEd5RKOtrLFmeLI3zdyUvkKgdBgbQ8
	 /zKuYlYxD3rQKuy4oDj0hC0LEAN13iG7VC3L8FjY7xrFwnRfW1b0FsS0ciw8I+enYw9w2
	 euSOaAxo4BoklUwG9p3iGcjD25/E8dCUXflgSFRRGNYvpI3CKQMSpeYVEfElrk+96b9uq
	 76/l/hjaNTfLn9uZbBopQz6BkQRHpNYwnJISVgKjL5TWXjSQcz8DsNTyHTk2IKqvDkq5F
	 WWx7Zrz8GqbA8l+wo3R3pFKkKLyeaTsYmG8kGEN6CETqHh6BDjREWRoqoPYwUYcpIXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594353;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=Cm5oQGFw1mu2FNPsF11S3ZtD6pkN70UdaWg1/ZUuGpc=;
	b=ls0jc/brg/gy3WKpZn77SeOA8ZisfteXMD/pwQFY8zrit+zrfpB9m2SceWpwieAJM86A
	 7daMLsF4xV0/0oFL5oFexE4qSA+srx+iDoSLNFZyqc6DHd6gBzgqDqTJTcYCSicBRkXdb
	 xWT89AuG0n7EmBN6FBcWdCZ9bZIxPh9+UNZ91kcQNHZ1D4ukb3ttWv92cV5F+g+rZz2e+
	 n0s0IO2CeQR36kHBPwdCoO2xg4iaxqDHssnb2mnXtFoPaCSfGdFse/xCGSvfg111rH20h
	 4DS12hYAJy/jn31snGEC6klOJ1u4nC50ZZEosCGiiGlQqbLfPQQnzUmHHexlSig264A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=oBJC94QT;
	arc=none smtp.remote-ip=136.175.108.218
Received: from mail-108-mta218.mxroute.com (mail-108-mta218.mxroute.com [136.175.108.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA29C606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 01:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA29C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=oBJC94QT
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta218.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c493baaf000b42b.002
 for <bpf@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 30 Dec 2026 01:32:25 +0000
X-Zone-Loop: 419b4e6b1b1a8f45062e5ab1c1b383e050a2ce5b67e2
Received: by filter007.mxroute.com (Postfix) id 4jzXch09MczWZpJ;
	Wed, 30 Dec 2026 01:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Cm5oQGFw1mu2FNPsF11S3ZtD6pkN70UdaWg1/ZUuGpc=; b=oBJC94
	QTj1/MioixMYCDhfzyBy3jvLMa45JtHZUcnf8cOMQL8LEunwMNCnXsr8tv++3a9qzRm66keSTHrfK
	bO/IaPtG/gJbJkxW4ZCLUEVB08amajJJEfd0+P3/1vo3dwnnbvD4lR/hFL66eT7jXWjtie9z7Gte4
	ma0dUhCZCZ39VOCOC43zQCHVQywTVjtZvQUuw3IYk532Vn74BARLvArIJelj3QF46PIPavjF7E6Hk
	Ot+o4fC23Z8bS7bMtl4D9Z29/XdV1iwl8TWDgA8o+XgFCmped2VzED6UUKZYpQXgO4cf9Z/ZYaKAk
	04byIs1YoAq0/MLxL14BEov+yJuA==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xiiY6-000000020wx-3u18;
	Wed, 30 Dec 2026 02:32:18 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH net 2/4] selftests: net: udpgro: do not attach an XDP program
Date: Wed, 30 Dec 2026 02:32:02 +0100
Message-ID: <20261230013203.40668-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-292136@kernel.org>
References: <20261228224107.3297441-1-valentin@devling.xyz> <20261228224107.3297441-3-valentin@devling.xyz> <sashiko-outbox-292136@kernel.org>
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

On Tue, 29 Dec 2026 22:42:25 +0000, sashiko-bot@kernel.org wrote:
> Should this include:
>
>   Fixes: d7db7775ea2e ("net: veth: do not manipulate GRO when using XDP")

Yes, thanks! I'll add the Fixes tag in v2.

Valentin
