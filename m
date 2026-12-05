Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491636;
	b=gl6adL10GA+I3CQ2KWx7OpP0K/Ds+KFSbc6kOkFlNYtKMt1LF11HFVGrA+DfvvD5/l14
	 aiKwqY2X5cs2ICigZRQfDZ3CAiNxzrkvez0089iqeacWEj22kwIPaASA3wuR6ebhIHBKp
	 Su9lEnGVEvq5a4WbZDLtRuGuKcc3IaBDqCSI+HHAX4Ff2MvQBN9pDdCZsb7fOi8zSTdM8
	 UuuYIUvJiBY3FnYznRFdH97jWXh+n/1j/8AllA/R43QAlwb1nDULr1jyBzSS9ZAZRJoRs
	 zg93IT0TLzPS7rKGPncpfiiOmzWkEwuVgkVVAi1FniIqSJwoY6gTQgNMMEjw+Yqj3Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Cgp/w7xfWgjOFycddAd/M9u8fX9Q4mN3xugGN5oRRBo=;
	b=o3js9riTvOiVrBdLDYOA7E0jzEMplg0RLSSWi2T5KxVCKkL2Y/PyppGW02gZHicWg66N
	 BW9GIK/mNU6Z4/NIge65bhUeu7sJqH4vLMGdrqRcjHbfWDQ6SGyKkK/fye8tMoxrTicEN
	 ekNnLaL/WdSzuaVbAhfJKdwlxaLcwnlwCZvP2+lIDwELAXOO9p6QV34wsLXspITHVQqdj
	 l9qdUGSqbFuWihM4H+8Es6sUvCAwK/wlcxsuJXw45h1sTcvymPlfaE3xr6HW+RvhDKK10
	 6cE8MO7csguajrWmej0L8GEgLgnhejLQeUq5x7Cd8FeL7WkP2wab5gGvssLweHlAWvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYz9qcfM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B62E606A31F;
	Sat,  5 Dec 2026 17:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYz9qcfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52F5D1F00936;
	Sat,  5 Dec 2026 17:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796491635;
	bh=Cgp/w7xfWgjOFycddAd/M9u8fX9Q4mN3xugGN5oRRBo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=cYz9qcfMGflE2oxjCWEV98cBt2/8DG+LQ3CQfFBs91GxOqxePUqA93ZxKHsEosIyw
	 uUxZj5syvHmIEkLo3thLvjOvEp7oDzWGelbBnlFab/UPiAg/CoMLYd9APdt+pp2kYp
	 sDiJ83WpXkErME0nD5FJO2prml2JEFA+rTTjUWvBjzdpxgnJjfI5+0jdMqpjxs1EGJ
	 KYZYw0eNUbCpr2sn4AANc3zwjPDSFyQAHYn0JZiuggsYeqg4IUHu2d5f5477Q3Efi2
	 pMAfGje8Ur2CAA6TNaTkOdVd5jr18ETi6vMQ0EVhIwHiB7bhXj7qI3XwVtp3zVInpE
	 KYgswzeZbXH4g==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: alexanderduyck@fb.com, kuba@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, willemb@google.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@meta.com, sdf@fomichev.me,
 horms@kernel.org, dimitri.daskalakis1@gmail.com, bobbyeshleman@meta.com,
 daniel.zahka@gmail.com, mike.marciniszyn@gmail.com, hmohsin@meta.com,
 leitao@debian.org
Subject: Re: [PATCH net-next v2] eth: fbnic: Support XDP redirect
In-Reply-To: <179640788740.3146.6062961675841789495@kernel.org>
References: <20261203180924.3862144-1-bjorn@kernel.org>
 <179640788740.3146.6062961675841789495@kernel.org>
Date: Sat, 05 Dec 2026 18:27:12 +0100
Message-ID: <87h5grzlhr.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@kernel.org writes:

> [Severity: High]
> Can multi-buffer frames redirected from fbnic end up as skbs whose
> truesize is much smaller than the memory they hold?

Good catch, but the fix belongs in the XDP core. fbnic already records
the fragment allocation sizes; it's the frame-to-skb conversion that
ignores them.

I'll keep fbnic v2 unchanged and send a separate core fix once it lands.
That will fix the same accounting issue for ice and idpf too.


Bj=C3=B6rn
