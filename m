Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442608;
	b=eEVAp3sF6RqjShwVBVqjOyuq+agP8utzDfkV18I7sKMzNu87qb1y1YwjNZ4JSugknHp1
	 /RaNTHbhbsOhqCNtJkSmI5wlKnV8rExsAoS7yJBI1k9rVy4er4aMFW8QazVQvF031VLYX
	 oPHgquryDR9ndQ8aDiRnPdjRZ1lh3J9ixYkJepQZI/Ic0ecAFIz8SRMOOq3ZZPYyphcMz
	 rqfd1TSV+ZE4TvBnpYO8r2sj6MvStWuujfLBhrs9C14O7b5d5/CFj5bqCiRn3u5vRLfQh
	 G7irn1cwHWbuBB642jk9ZJBN6EHSTcY9diRrtG/EyFVrmfZiYVcagJ6OGqgSrWIJStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=txVJgRVCxeyZAPZo4YM4ZzM+ZpgOPJGtj7IcUN9zWhc=;
	b=y0u3QMajesqCOFe2l2aTzCg7l+guX+xMfuUy0/+KtF5hy2l+5XKmhYFdlqs6mnHHSfSd
	 kyzlE02T/cUa6njJNmzhTnA8pfLWWAzJa0TwscCYo7oli1HTzLvgBvI1WNxUqaF+WFkM0
	 6I0jVXFR2B1+t3fdOdT9WYOVS5eXuglN3uY3E99COoEXmWPv42IVvdMozHY8C2fbtGUty
	 YZcR10Pfg7ZB2nusPtpGKrl0gFbZQtW4wFWIivWMkGXZ2kX3dD0jV2aFLgW2FxdkcaJKI
	 CwMbLVStSiBu2DCSGEd5M45sIakNQddo444U2tCfL+TiZcUwS/VdxzFXQqdyfuof3Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxMnfL5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABDB606A32D
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 03:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mxMnfL5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 637A41F0092B;
	Sat,  5 Dec 2026 03:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442608;
	bh=txVJgRVCxeyZAPZo4YM4ZzM+ZpgOPJGtj7IcUN9zWhc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=mxMnfL5F3MLqldgQzxqXwxItu2khhlnZpnvhRkQDUKQupAsasAwby5psxfLxfEIPc
	 bh2hLY6kSnaMjVxlRkAZvHlsTmLKTcxdQLBBVrVhtS8yFIb/xgm61U7KYwISXmrkSK
	 4JNJ2RIdcL3pVfFRs4QJEKeaO7sTaFmsdrf5MCpVh8/hk4DSxGRALMGn5xkuJEvcm6
	 Fp2m76Yv42bYfZr3kCDkFmja/MTJlC04Fo/9jdS/ZDzZAaRWNQDieZCkHFO9vSSb8Z
	 1lU37hxJxOsv8XL6fc7s3Az4zZ791tDIQlFtfzqv72SrCwgPJCMLxpXxYk+tKhxlcQ
	 sIif/4675gQ+A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A9B3809A12;
	Sat,  5 Dec 2026 03:50:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH bpf] bpftool: Fix address comparison in kernel_syms_cmp()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179644260690.2040239.5369963302182732830.git-patchwork-notify@kernel.org>
Date: Sat, 05 Dec 2026 03:50:06 +0000
References: <20261204170206.73462-1-arya48.yavari79@gmail.com>
In-Reply-To: <20261204170206.73462-1-arya48.yavari79@gmail.com>
To: AmirArsalan Yavari Darani <arya48.yavari79@gmail.com>
Cc: bpf@vger.kernel.org, qmo@kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev

Hello:

This patch was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Fri,  4 Dec 2026 20:32:06 +0330 you wrote:
> kernel_syms_cmp() subtracts two unsigned long symbol addresses and
> returns the result as an int. On 64-bit systems this truncates the
> difference to 32 bits, and on 32-bit systems unsigned differences
> above INT_MAX become negative.
> 
> When /proc/kallsyms contains addresses at least 2 GiB apart, such as
> low per-CPU symbol offsets alongside kernel text and module addresses,
> the comparator can return the wrong sign or 0 for distinct addresses.
> This breaks the qsort() ordering of dd->sym_mapping and causes
> bsearch() in kernel_syms_search() to miss symbols or match the wrong
> entry.
> 
> [...]

Here is the summary with links:
  - [bpf] bpftool: Fix address comparison in kernel_syms_cmp()
    https://git.kernel.org/bpf/bpf-next/c/5ce5a3c50a7e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


