Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563314;
	b=HoCAWELJKvumP/YmCT0g6THpDeFK0tFmeYLZv/ZAgEFjVwQmUXEAItgzvIrnR/sg4Jng
	 ARSkhQ14LFSf03xeTI9XcQrCOXtGILNb8lkWj4gwG4Hy9Eb/+duvxSt1rCo9k/zgNTrzB
	 sopgs6tB5VTtE4ZXFybsDmIQ0nlPqmKm1U771kAYBNaLnlvEzxY0XyZu/ZLu1pVTrrV1g
	 5coAZ6n/2+rFN+gVj2FvZPfbCd7L7cYnTm1dWO5+6tAfEjirmgiRA+zvGJ1xDmW1MBOwM
	 XmTOydIU6aTgoCmBAhyjPh+2qAslMRB2i67qEtzWHbu9AbjtK8fBbQPB+ri8CD+KLQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xR/aJYj3W5Go6+nq/UT8bMnbhI3q/T8mMT4McqXWynQ=;
	b=4CPYbIhbZNlGMLDJZYr65g/pYWmCoqBVUj0bBL7JyYKccUpxy5OC0iMGaf8LV+PPbt6r
	 uK192rHtwGu0wmcqdcmjU1kkc6dhhF7WuzNlqvvYbf/tBzZSpYOLydGh+FLM8qZlrmnww
	 Bk5SWxKEeLKFzGOwTrS1sfDcdJcR7dhXUVGlHkvzaH7qO2gmWyCzxAQEexBpxAZ073JWA
	 JZQbQOS3fk7Uxo7BpZd2nwmS5F69G/t6jJvysCi9ZKXfwvc52nhPr6SuLK/yR3S2IU8dc
	 ksjGYqUy2iBBi1B3n/wB3Xu93xbjMbcDmNk7qvPRluO9OjniAdrV868WesvSAwPlqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJX6l6BV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B25606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VJX6l6BV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7EEC1F000DC;
	Tue, 29 Dec 2026 16:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563314;
	bh=xR/aJYj3W5Go6+nq/UT8bMnbhI3q/T8mMT4McqXWynQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VJX6l6BVdpai1dg+47FfQVXhJ4ct4upzAI2nLDTFCRduZkzYjL3AamaW+di3Bfhmp
	 7mFMMMz2CDB9bmAqovZFpgoLlrP00PBjRlRzi6U5HWRI1m5xNmXk/QqpwW33WrGXnN
	 LieDbSL0csbwE63ykJuAz7JKOuWlIWCgmUHMKooG8b+LggbnbbHG02G6abAOPY/RNj
	 0xVuXX1AnHMd/UEUoeO6I729YyE22aOFh8JaSLmIt0S5yjrqGq/xphp+3cYpZyVOvo
	 AVr7AyB54QzsuMlzXJKBqVGRkbx16Hpn3nN1srAeIzR+OJ5eSOsIVRCOU6v4jlpFar
	 0MuNj4xYhme8g==
From: Geert Uytterhoeven <geert@kernel.org>
To: alexei.starovoitov@gmail.com
Cc: andrii@kernel.org,
	bpf@vger.kernel.org,
	daniel@iogearbox.net,
	eddyz87@gmail.com,
	memxor@gmail.com,
	torvalds@linux-foundation.org
Subject: Re: [GIT PULL] BPF changes for 7.5
Date: Tue, 29 Dec 2026 17:55:11 +0100
Message-ID: <20261229165511.2592357-1-geert@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
References: <20261220220522.3340437-1-alexei.starovoitov@gmail.com>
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

On Sun, 20 Dec 2026,  Alexei Starovoitov wrote:
> This pull is much bigger than usual: 90k lines added, 26k removed, and
> 440 commits from me (356 patches and 84 merges). Half of the new lines
> are selftests. Most of the rest is the verifier.

FTR, bloat-o-meter reports a size increase of 179 KiB for
m68k/atari_defconfig.  Given each kernel release increases kernel size
by ca. 25 kiB on average, we have already consumed the budget allotted
to 2027 ;-)

> The following changes since commit db76e4b3b62c3466ba829ce49da26324be6ae1f2:
> 
>   Merge tag 'bpf-fixes' of git://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf (2026-12-16 08:55:11 -0800)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git tags/bpf-next-7.5
> 
> for you to fetch changes up to 6eb627effe3d01088c29ad34b9d9434141efd8a3:
> 
>   Merge branch 'bpf-fewer-and-shorter-rcu-waits-for-tcx-and-netkit' (2026-12-19 21:07:38 +0000)

Gr{oetje,eeting}s,

						Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
							    -- Linus Torvalds
