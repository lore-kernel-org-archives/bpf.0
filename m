Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102409;
	b=ckXFkeKnDNgGHQLRLKENG9PQFbqYlKayudogNZe5Ux1kKsIV7AGaCMlQayjayKG+CWPC
	 m/Qzeo+fBjvnJBHkWEzdCR4GLfuaDM+kFl49wwBRMwklpbNQA+nXPZBaXTSNHbTJ4S0BC
	 UqdJA9LWTOCcGRNmDzbCQEQ8pgfjRJrls94H7Sw8G3tKwe3W24aypTQKZfyteQ77/MEeN
	 G02n9uLUjAZ462tfRpvVrB0R3jN+tfAVj5ohnMTxemKvwt2gPA8DdE2H2mpAFXlzZ6MAb
	 OaFqo9ctBGD7FVufyjhCGH2ppbAhu+Qj8hVe0vm2iD4FS46CDRkOA2FB+87JG0JZ8aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6D1Oz29RTK54EoQawzA/e+CCiVBYn1WuYQsxeT8VqI8=;
	b=ODH/dClSu789XH03H/6PzlvuHf9eBZwPd+4vf0NzbjFbLTo+pbSQ1teNw7ZqBgZQAON3
	 ydX7DRD6Fv833cF3DjCoTstyj77AX8YkHUR5gCRd3U2HV4dSR6oR8hdgjqeymjEQjqCf8
	 Tvm95gPdRn6elnziKR1uNOZ4a/Y+h6C+hG+rC/zlHavYnMAu1JL9zRW9igxacg4yXcaPI
	 xLbOaWHppA3pJrrMGiHq1FklrrqNMNXWnu0G7d61jyvgDGlcpxMaBiWpPwHPxutlUABwl
	 eOF8FoXIbjJ7dOz/f1RkXM1b+j0rwP9/bGg7yz0t9h8Lm2I1kT3dKuT71UKQbXEb6mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVQ7ICeI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7F8606A31A;
	Tue,  1 Dec 2026 05:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVQ7ICeI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A0C81F00893;
	Tue,  1 Dec 2026 05:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102408;
	bh=6D1Oz29RTK54EoQawzA/e+CCiVBYn1WuYQsxeT8VqI8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jVQ7ICeIfNHPQguKQOwy97yboJLV/3trVxDETuKc2N72NgHPJD9qmXHSytnd0+dLg
	 P6DUBsuuqF9kvFHlz7RqqB02A5JxzCdLiIzFQ9ovtHguwZ0Bp2qkI0KgDI30tBN/to
	 KzTyDyC8cvVsKma1rA+IanjlLH2ImAhpRshy4hMZkHnf96jrWS3okNwHbyJoidvslZ
	 HpHU9OzAEoRvmy+NnVVN7UU/4r81oEkXNvQDuNVXDEY8Czd1UhR/oSfFHL+LlLvjIZ
	 lUDLzzcJe0ZzNfBzYrY2tB/DZWbZL6MVjhLFn1DZlgaPFcN0WLbHLYWQ/ZoGdDAinO
	 6Eu71ZbrhMmQA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 717F838068C0;
	Tue,  1 Dec 2026 05:20:08 +0000 (UTC)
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
Subject: Re: [PATCH bpf-next v1 0/3] bpf: Do not follow __iomem pointers
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179610240699.16890.15608683447285641057.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 05:20:06 +0000
References: <cover.1795834380.git.memxor@gmail.com>
In-Reply-To: <cover.1795834380.git.memxor@gmail.com>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org,
 daniel@iogearbox.net, eddyz87@gmail.com, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, kkd@meta.com, kernel-team@meta.com,
 dave.hansen@linux.intel.com, luto@kernel.org, peterz@infradead.org,
 tglx@kernel.org, mingo@redhat.com, bp@alien8.de, puranjay@kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to bpf/bpf-next.git (master)
by Alexei Starovoitov <ast@kernel.org>:

On Sat, 28 Nov 2026 03:53:14 +0100 you wrote:
> A BPF tracing program can read a device register with a plain field walk,
> for example mdev->common->device_status through a
> struct virtio_pci_common_cfg __iomem *. The load is a PROBE_MEM load of a
> mapped address, so it does not fault and reads the register. Such a read
> can have side effects. This came up in the discussion of [1].
> 
> Patch 1 gives __iomem a BTF type tag, as __user, __percpu and __rcu have.
> Patch 2 makes the verifier hand out a scalar for a struct member, function
> argument or return value with that tag, so a program cannot load through
> it. Patch 3 adds selftests.
> 
> [...]

Here is the summary with links:
  - [bpf-next,v1,1/3] compiler_types: Emit a BTF type tag for __iomem
    https://git.kernel.org/bpf/bpf-next/c/b07c1898b0e9
  - [bpf-next,v1,2/3] bpf: Treat __iomem pointers as scalars
    https://git.kernel.org/bpf/bpf-next/c/c6fec1b3c1ed
  - [bpf-next,v1,3/3] selftests/bpf: Test loads through __iomem pointers
    https://git.kernel.org/bpf/bpf-next/c/8d958e9e763f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


