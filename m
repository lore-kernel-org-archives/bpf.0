Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798731986;
	b=vMaP0w10UVS26QLQqGaHwBBFXdUgbwNQwZfKo1jFzhwaMMb4VtPsXnFOMYXgzZbHfYL5
	 2uXQfHzuRxLwla5lQ7VskEZacDBtsQdN58vPCW6+PNDgfaBkwxB/6gTfZHsIjpvDforuA
	 we4OskWywxMx9Idk6AzrI8+5MD35kDLUFGkpxoQgF2xNMGJ8oOicF6V+sptnJoRAI/Ozs
	 nr0gN9uK6uXRaEaEHZdB1Qtb+zPEHoTt3emflLDitWjZGqC9aalE+qOW9GXmfV7WpafM3
	 SjbRipvio/hG0qtBWNmc9Yqx7mQKQUKNeoW5LrvCTCpy8keHrj+R3ijKz92GmOvSX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798731986;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u0voAHhc5grla8S61/70ytjM9s6/F9/oZ0x8Bjo1W1M=;
	b=WWa7MHc+T3bXWtMD6wrzyBBndffh9EHHxksIYyHBNEAD08lCoWqMsOGKmweEV7cG5Hc6
	 E3sm7agrXsZYO5Udqe5r/Yu2xW+RPTWq4ahnv4QwSatXWqj8Sv1ODPNeBwWHryrUJ8U2G
	 +7wnFsq3sLL1m8FQykAw+oUYtUocu3NOkznsTaAL9r9+CuK2Rj7TjcVSTUUmOs4hTQIm0
	 g3bFBLBcharQXI+ZTaYlz13rerjw4Mjq+yvsnM/XUHmdB6c+9fERbyou5gF1vwr3Dyb++
	 WO1wvQ0oA0oNKkxkrCPxvTl76IxOAMMHAkWXA72Nd8xg3cMhf7aEO+g+X1R0L/kMmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7YcfcZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5CD606A31F;
	Thu, 31 Dec 2026 15:46:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l7YcfcZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18CDA1F000C4;
	Thu, 31 Dec 2026 15:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798731986;
	bh=u0voAHhc5grla8S61/70ytjM9s6/F9/oZ0x8Bjo1W1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l7YcfcZs5HjacpSrmVrpeN4mUWZOEtLcyjhQFjuGpRK59LOKWD/aRotDdq/Vcjqcz
	 xZqKJ9rvZrLXkOLYuIJHnfcmV/TsZUHvLIe6D6Hl7DDiyq9WXSt3j5rFTSvDC1LDQS
	 5+44emjaUE6VDBoeR8454jmrNKUwUUvp2VzRpbfB/X5yzfn6GW4Yg+djiHZGdzgwFJ
	 G2l0q9jK8CM1efDGhrxc4U2kU6aTHpVJMTw7fobcGwdjwx3VnTNUfmky5i5RofbmbQ
	 a3v16ErjR4TKHCBv7KGqic/v32g3XaSABe+WMCtxMO1dn3lArUPRMJwbR4SSlPLTh2
	 mexSXVbYMqpYw==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kbuild@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] kbuild: Relink modules when scripts/gen-btf.sh changes
Date: Thu, 31 Dec 2026 10:46:23 -0500
Message-ID: <20261231154623.101632-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <7154c905-0fe2-4c94-bc7c-a611930b9cc3@message-id.t-8ch.de>
References: <20261231143605.2207987-1-sashal@kernel.org> <20261231143605.2207987-2-sashal@kernel.org> <7154c905-0fe2-4c94-bc7c-a611930b9cc3@message-id.t-8ch.de>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 31, 2026 at 04:15:27PM +0100, Thomas Weißschuh wrote:
>Does it matter for external modules? The vmlinux dependency is missing
>in that case, too.

No, you're right. The kernel is read-only for an external module build
anyway, so that only leaves a module built as a single target. I'll
reword the changelog.

>Do you have an example where it is missing?
>At least install-extmod-build installs it unconditionally.
>IMO it would be nicer to drop the wildcard().

I don't have one. I added it when I saw that make leaves an existing
module as it is, and succeeds, if the script is missing. I'll drop it.

>This really should be split up...

Agreed, I'll move the prerequisites into a variable in a patch before
this one.

-- 
Thanks,
Sasha
