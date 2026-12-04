Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393362;
	b=Pg7E+ERDZ6n1dhhuD/HAu9juxj3xeDnrWUUphXi2AqJ0UZU8AllzuKbJCYHSght1DLfO
	 7ORmtSF1ELzaPN3XRnM42CujuUmBwB4ojkjdveo+DKAMESFMtuugO/XmGdIPRFNooo61M
	 prQfJtffTI0KKBl48V8kXBjcstdMA1KDmJx+/KCQh+gIgxr4BmrXAw5Ddh35ZsPF42Xol
	 6/aaVLR4Th+2TlNngDTQHgvQPRrOMqDh6RXO1CpTZ2GucdslN+7VM2i3uGhLjg6Uxuj9N
	 99uGCLv+PBuT5Qp2uokW8jfzXDNyBmI4HRvDjTgSYDQVZsqGF+SFaVWZTiNFIhpxupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=7JIe9qooc/lfO/4+NeChm4Loli//sQ6SswidSg9qXlc=;
	b=mB+CpcG13NbUi38C3RUJKMHHavv3wFUsfPjWGKkzvNpxDbyBzE20LnUFv/H2JaZEaLCf
	 qLEpWUnUMvGWFtxTnnW7IufGZRkdFBCxtfIme4Fov2MXhXBoxakOJjcQBHGeM9esfS8tQ
	 XsEaManUg8aKOsMXSZLpsMcoMmuAAf7wuffKXJbIALet744Z+acyXcJMK82LndabgYIju
	 svHUJkOdLyhBrx3cywWjWinNc7U2kUEqHj4IZViFptxGxs1ruqkGsaJoEi3Z9tqg7xfsz
	 XATUABkC5qTi2wjNabdT9R9TB97zwAJEvmEgySsiJ2zYyZVqM8f0iBvcoVOa20mGweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSCSeix0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C48606A322;
	Fri,  4 Dec 2026 14:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSCSeix0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09BA1F000C2;
	Fri,  4 Dec 2026 14:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393361;
	bh=7JIe9qooc/lfO/4+NeChm4Loli//sQ6SswidSg9qXlc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=iSCSeix0dayZXmiO50GpZBOc7M29EwOy5f+bJhqOFUzOUWXSwN1KCxeY+//xmBYR/
	 aWfk9bd/bPPv+L38eEBJXX2JpJlNJ1H/osrItE98rz+Xe+7R+/x7D7qb3A71+5MGQ6
	 jAGQ/fkojGPhsRJl3Fp+oJoYpgyOsuFmCKgO3qqdvlYADO5IaoTHcjnfdqUtxrp+DZ
	 2AQLWM3z+MtakZvmjhxIzoa1Ufgm9/IDOJbaxyw+vBYTj0Te4/AR5/35uvjG2lFk9M
	 a9AEaqlzCvrIHs85/kWqhTyIMIs/mNjWUu6haYjCXU0lT1fFpeuzPoXJKmsaN4bszT
	 ZYiafLUMXMaVA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de
Subject: Re: [PATCH net v3 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
In-Reply-To: <179638077683.3146.7227826095174306078@kernel.org>
References: <20261203095647.3448925-3-bjorn@kernel.org>
 <179638077683.3146.7227826095174306078@kernel.org>
Date: Fri, 04 Dec 2026 15:09:18 +0100
Message-ID: <87zeulyw6p.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
> Is "up to 48 bytes" the real upper bound, or only the overflow for this
> example?

[...]

> Could the commit message give the worst case as the whole shared info
> rather than 48 bytes? The code change closes the whole overflow. Only the
> stated impact looks understated.

Fair enough, I'll tweak, since a v4 is coming.
