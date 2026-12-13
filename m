Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153865;
	b=1MwBB09E7RB1TkpJ/ZeNb9OkHQHpSzSz53ibN0GRXnPJO87ymTGRCnfy4TFDrWluO4iF
	 zSO0rYfe0y+Or++Bw1c7wt8VFeI3Dd4EkTTWYJUv6RhRh8TZrWW6oo3RFIViHVqLdUoad
	 m6W7zb6YAkhVYLe4uuE0nImwgQMnm4Xbu8YVe6wE1ugqMYZN1VDaRs/iNzPjMO9yv8jQx
	 n2pYwp+gtVIGByMspicd68xgr1zVGs7U5m3drtL2+W1yYEUFakjRrSI4+3wQJ3ZCVUckN
	 Mhs1d0GeAakkhpLnGYcmkoCAV7mwAx1HVZrluqRW0vqP3h4dQCGy8oALZ6f+b0q+xlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153865;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=jwE4YD2ThVGDj/M453dTZBtOVZJeNwN7/rfZFrMUrRM=;
	b=Ed5rYvupba84GBELt+sbE/Bmgl/7JhzXthIDnhhDZLRGQiaAMjdGMS7xu7PTG1U2q2uj
	 mkU5HCvVlHTHuSjWv8DXpx+U4tB3qyM0+ITFo90R4jZorcVslTIGVAl+Qjcx33QwN0cXr
	 zdv2XwIw7AHsMw3Wql2UoRTCOqA38yvKj9YYGT00MoNyuVr9ZUHwgcrxmVDRvRCCQRA4m
	 2QhhyqKOXd4wVYLvo2zlZR27+o3JADJEeMqpixvYksK2Onac1WnYlIacpIkMoYnbTi8eE
	 aXNgUlSn7LeKVEBKq+zNemfxOkloXIMd5UT4q+H3XD26dI9qOeRKjiFYfsHmANXuo4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SysvrNEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0644606A31D;
	Sun, 13 Dec 2026 09:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SysvrNEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 593081F00936;
	Sun, 13 Dec 2026 09:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153864;
	bh=jwE4YD2ThVGDj/M453dTZBtOVZJeNwN7/rfZFrMUrRM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SysvrNEpxZiftwg5J0MOttRXHqGbXii+IKgVNh1EuaX0n6mQlTEuW0bS40bHxN0Il
	 4Hesu6Rrn+91/Bmzsr+Iu4Fg0i/AKBp8lMNUZ4pYlQ+Oxxpumo1GoP3SI2LWDCCdNn
	 nqaK7YR33NUGVOvGPHmPXVNxOc36PY8tPVf4Hzr7/Y2Kcdu02O/9ILNvid3XtfXN6L
	 O0AYMTezQiy4cP9ul1KWi7l4ksi7jp/2E2IwjJJ3tljP6k/SDKsbe+KUoAnp7OecHA
	 dIlDRhdPWv9rD3hVS3LgCCieqlle9oE6YmnYAFfXkaDaG/ASaJhnIdT9KVVj/Vl+0I
	 FprxZA6DqI6pw==
Content-Type: multipart/mixed; boundary="===============0190792949709002332=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1f63fe1b0be9304a7297fdfdc456c51194d98026276ab1d2f3455c959f53e1c8@mail.kernel.org>
In-Reply-To: <20261213084828.176663-1-dongtai.guo@linux.dev>
References: <20261213084828.176663-1-dongtai.guo@linux.dev>
Subject: Re: [PATCH] LoongArch: BPF: Fit the return value of a prog to the return type
From: bot+bpf-ci@kernel.org
To: dongtai.guo@linux.dev,chenhuacai@kernel.org,yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,guodongtai@kylinos.cn,bpf@vger.kernel.org,loongarch@lists.linux.dev,linux-kernel@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 09:24:23 +0000 (UTC)

--===============0190792949709002332==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> LoongArch: BPF: Fit the return value of a prog to the return type

TL;DR: Test issue: modify_return_width is still guarded to x86_64/aarch64, so
the LoongArch results quoted in the commit message can't be reproduced and the
new code isn't tested. Should __loongarch__ be added?

>     LoongArch: BPF: Fit the return value of a prog to the return type
>
>     Enabling the BPF selftest modify_return_width on LoongArch exposes
>     failures in the bool return cases:
>
>         $ sudo ./test_progs -t modify_return
>         #282     modify_return:OK
>         ...
>         serial_test_modify_return_width:FAIL:bool_ret unexpected bool_ret: actual 256 != expected 0
>         ...
>         #283     modify_return_width:FAIL
>         ...
>         Summary: 1/0 PASSED, 0 SKIPPED, 1/0 FAILED
>
>     [ ... ]
>
>     Fix this on LoongArch by adding emit_narrow_ret() to normalize narrow
>     return values in both a5 and a0 before saving them in the trampoline.
>     For bool, truncate the return value to eight bits before converting
>     it to 0 or 1.
>
>     With this patch, both selftests pass on LoongArch:
>
>         $ sudo ./test_progs -t modify_return
>         #282     modify_return:OK
>         #283     modify_return_width:OK
>         Summary: 2/0 PASSED, 0 SKIPPED, 0/0 FAILED
>
>     Fixes: f9b6b41f0cf3 ("LoongArch: BPF: Add basic bpf trampoline support")
>     Fixes: 8b51b11b3d81 ("LoongArch: BPF: Sign-extend struct ops return values properly")
>     Signed-off-by: George Guo <guodongtai@kylinos.cn>

The commit message says modify_return_width was enabled and passes on
LoongArch, but serial_test_modify_return_width() in
tools/testing/selftests/bpf/prog_tests/modify_return.c is still guarded
by:

    #if defined(__x86_64__) || defined(__aarch64__)

and falls through to test__skip() on other architectures.

This patch is the only commit in the series and does not touch the
selftest, so the new emit_narrow_ret() code is not exercised by the
in-tree selftests on LoongArch, and the result quoted above cannot be
reproduced from the tree.

Should __loongarch__ be added to that guard, either in this patch or in a
companion selftest patch?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49090504045
--===============0190792949709002332==--
