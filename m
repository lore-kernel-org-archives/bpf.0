Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612185;
	b=3rZ9IKX397zuKcGhBQIEw68Nw3kXHyYKq4ZnpjUVO4PqGrKMwc3JPbm7WL85fO99gZ/U
	 1TFiH1hBK0T834eOs8uHbEB/w+3OKD5brG54/qYYpV4OAKzAivCWjBDK3DIeZLV+sIX4h
	 XHMGgBCWbhhfesD7VGdJt83WM8DCPNZFt4vnK8jlVk7EqEYTRAFohqRMl9Swi6p5YQ1tG
	 s8Qrvk8GK7nrpngndFmyFzMVHJJV8mlk2o537VZ8+SBPWKjkOUXiDd7Mwx1UhhBCHk5JO
	 nbse33K7B4qKkRln5rSeB9NTB8wKRDlhxZbm3s4N3lp+1S4Yt4XftneRwq9GDQHzt/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612185;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wKeFOMqjJzVsa0b0f8H6Rmmvwh4HimzKuYipkGCohi4=;
	b=xuM9DiqTWoitqotk/vc/Mx0OpJEvfSxYE8J0l5OYQAnKAKIzTKyq5vpX6cBtd36Ysfu4
	 Wt5UVQFPPpefl7xaTQVNpku8/D8MHBWuSlPAy0OOVDAbZoC29AmSsNkaOMJRV4XvBZl/a
	 XHoqc71CrBpvx+2hvjSZiyXA3+dvndSHuSd2AeuMTSpaP0TzjvB7cVlZ5cAek6pXL1cLS
	 X80LmLglwR/sWC8S09ukf7QPrnwaUxynkSzW73PjrsytwfW/ULM7OSCVhqL1RmOvrr4fH
	 GlNp61x0O7xVdquDf6V1bPUTQ6ODgLux+aH5YYPUf8hRDPw28ZyNxMUXYw+giFwcyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9+hy8YU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7B8606A33F
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 16:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9+hy8YU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348B61F000DB;
	Fri, 18 Dec 2026 16:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612185;
	bh=wKeFOMqjJzVsa0b0f8H6Rmmvwh4HimzKuYipkGCohi4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=F9+hy8YUxpKIfXX4w7CPBVan1JKwhER0mM4aDL9GwLOl7q4owUdcYgcRpaODlM+6g
	 dC4VCfxvfpEv+M5NIgQiqLefTQtsWSGid4lvI36sL3V8v0KL1/RyMkPOwNQ4Hm/wmg
	 PPCj4D3o8parZFCOROkj1EomACK7smHv4laZBW1uOXo0dSZ2Rdf+ecEsQZwjW72q1Q
	 rrxTh8lHJYfBe8wyZUtNnti3NWi7L2j5xCpLmTjAcjvtmWLry0kFx6w9cdCaBHWI6x
	 1ke4ZQUyYfKFahsyK3OYchJOxqveGfiyd1ty3f4wS82XL5je8OUvWgN0x0ObppmRW+
	 8uUwEs8Fhrx1w==
Content-Type: multipart/mixed; boundary="===============4070129043671107817=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <28d68d8a522f3f05e71bcaeee050832dfbdbd4917acf2e3f767dc0138587f2bb@mail.kernel.org>
In-Reply-To: <20261218105020.1436821-1-m202672221@hust.edu.cn>
References: <20261218105020.1436821-1-m202672221@hust.edu.cn>
Subject: Re: [PATCH bpf-next v2] bpf, lsm: Mark nullable hook arguments in BTF
From: bot+bpf-ci@kernel.org
To: m202672221@hust.edu.cn,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,kpsingh@kernel.org,matt@bobrowski.net,shuah@kernel.org,m202672221@hust.edu.cn,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 16:43:03 +0000 (UTC)

--===============4070129043671107817==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, lsm: Mark nullable hook arguments in BTF

TL;DR: Commit message only: it explains where NULL comes from for the IPC
hooks but not the other annotated hooks, and could note that unchecked
dereferences are now rejected at load time.

>     bpf, lsm: Mark nullable hook arguments in BTF
>
>     Several LSM hooks accept NULL arguments that BPF programs see as
>     non-null pointers. For example, the IPC control hooks receive no
>     kern_ipc_perm for informational commands. The verifier therefore
>     allows programs to access fields without checking the pointer first.
>
>     Override the weak BPF LSM stubs with the matching default return
>     values and mark optional arguments with __nullable. Cover the IPC
>     hooks together with the other hooks identified in review, including
>     task_kill and socket_getpeersec_dgram.
>
>     Add verifier tests for the IPC permission and task_kill credential
>     arguments. Both tests expect the verifier to reject unchecked access.
>
>     Fixes: 9d3fdea789c8 ("bpf: lsm: Provide attachment points for BPF LSM programs")
>     Suggested-by: Alexei Starovoitov <ast@kernel.org>
>     Link: https://lore.kernel.org/bpf/DN8AQXU03UWP.2IW43LCQS3EMQ@gmail.com/
>     Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

this isn't a bug, but the changelog only explains where the NULL comes from
for the IPC control hooks.

The patch also marks arguments of quotactl, settime,
inode_init_security_anon, inode_set_acl, inode_post_set_acl,
secid_to_secctx, bpf_map_create, bpf_prog_load, socket_getpeersec_dgram and
the xfrm hooks, and for those it only says "the other hooks identified in
review".

Could the changelog briefly list, for each newly annotated hook, the caller
that passes NULL (or group them, e.g. xfrm policies without a security
context), rather than referring to "the other hooks identified in review"?

It might also help to mention that programs dereferencing these arguments
without a NULL check will now be rejected at load time.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50337639788
--===============4070129043671107817==--
