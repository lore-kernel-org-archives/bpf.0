Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588901;
	b=wHjbGRbMo6GolfHUPe3sS1QlLiri044S7cVKOziok/xZ9R4IMRiHQV+guxzzOC1exMbq
	 W0wPLEM/9DZ6/3bA1qSRO/yyu2iVtJnZm1i0O+hld+8z8l9Sn1j5yduagSxU/sIjB9CE6
	 M/1ssGtNJ9z+4W51PwjAbBUgie9wR24N4rxpq3KJwcb4jH729GIDgZJVZ+007iNc0Oepb
	 W681jeyVv4v3sRzokzax0MDqJVp2H/jsKuEyjJcC7DnmS3QGYHoDWHVMY+nYolLydbxXD
	 Z7p9yweEJvGvcc+ysE2kliss++AK2P9E1E9LTwgzDvqWnfxWBPxkzaqFZiJdkq78peQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588901;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=VnGMWLS56UyVv4i5v8Trl3Oj8uga5fK6jN4j4EM9S6s=;
	b=0zPM8G3/KatnFjC9YHpM4z4kyoBfsABe68mI8q6ca0+29e42v73xva+ko8vnaYciCSzy
	 ggdQ7kl7yui+lXHojqMpoVwD0kP5VNNlzYbPeMB62XTu/GBWp3wy3oUngHD59/g+qOWUZ
	 MlXTHZ//qC92T5BjJNaKaTGlajjlh7iGN2wqYJGfIdnbQtwM+PoHR/+K2Olx6FZVg/vks
	 K/nk+SEAKdjcAbBJOD4O/OKfuDrBAMWLDM53Ho3vFMCUOyCIAs8wHiHYoEnv4aBWszQte
	 J8ewqHjPGH/sdfgaVwtxog/nGbXWD/4/EQrlZtye6SLzsSIysM1Xf/VfCRoihB4DVRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="m771z/Tc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136C2606A32D;
	Fri, 18 Dec 2026 10:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m771z/Tc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C47B1F000D9;
	Fri, 18 Dec 2026 10:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588900;
	bh=VnGMWLS56UyVv4i5v8Trl3Oj8uga5fK6jN4j4EM9S6s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m771z/Tc1ZHguCHwXCpkw4BiSbTZkQIvDWgK09lQku9JFYcfwJ+rO6IkREIMh7Hct
	 wNnBtttIFqAfDSn+o18Rflb3BwY3dhbybiEShnB8aWfkes8UbD08skE4LW6N50tbQp
	 p4cx5ENoiMoi40pVcmsI7jx31x3XZs3IbeuUVmiqNOHdwyzQu9qU98XMyEbAU6Ujz3
	 C8UahMHbFfqm/6BwFqf6Bi8WGwks8g7QoAtzC1qMtEOcFto8En5vAfR1bEw3xQcGZG
	 L3l6FrKOA+SFqNbGX+TNy203xmUoLe+nWAa/IIjwM9zn7TgbkCX+T+kYWGbqHYRdQo
	 CDhz2y1dPsaMg==
From: Christian Brauner <brauner@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Samuel Wu <wusamuel@google.com>
Cc: kernel-team@android.com, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, 
 bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
 linux-kselftest@vger.kernel.org
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
References: <20261211013215.2443888-10-wusamuel@google.com>
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
Message-Id: <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
Date: Fri, 18 Dec 2026 11:14:52 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-61706

On Thu, 10 Dec 2026 17:32:12 -0800, Samuel Wu wrote:
> /proc/kallsyms is the primary interface for userspace to query the kernel
> symbol table. However, resolving even a handful of symbols or addresses
> requires reading and parsing the entire text file, which is often several
> megabytes and takes thousands of read() syscalls.
> 
> This series (rebased onto vfs-7.5.procfs) adds two ioctl() commands to
> /proc/kallsyms:
> 1. KALLSYMS_QUERY_BY_NAME: Finds a symbol by name, or by prefix with the
>    KALLSYMS_QUERY_NAME_PREFIX flag. The default is to search vmlinux
>    followed by modules, but userspace can specify a specific section with
>    the optional query_module. Each call returns one match along with the
>    match position, such that subsequent ioctl() calls can continue with a
>    (position + 1) call.
> 2. KALLSYMS_QUERY_BY_ADDR: Finds the symbol that covers query_addr. A
>    caller that needs an exact match can compare input, query_addr, with
>    the output, sym_addr.
> 
> [...]

Applied to the vfs-7.5.procfs branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.procfs branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.procfs

[1/8] Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC range 0x10-0x11
      https://git.kernel.org/vfs/vfs/c/de999f04c527
[2/8] module: Add module_kallsyms_query_name()
      https://git.kernel.org/vfs/vfs/c/3ed2ff2f526f
[3/8] bpf: Add bpf_kallsyms_query_name()
      https://git.kernel.org/vfs/vfs/c/be3b1d4466a6
[4/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME ioctl to /proc/kallsyms
      https://git.kernel.org/vfs/vfs/c/0b2ba454ba35
[5/8] kallsyms: Add KALLSYMS_QUERY_BY_ADDR ioctl to /proc/kallsyms
      https://git.kernel.org/vfs/vfs/c/39cfbe8428b6
[6/8] docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
      https://git.kernel.org/vfs/vfs/c/0bcfc8c90387
[7/8] tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
      https://git.kernel.org/vfs/vfs/c/3c543b996c1b
[8/8] selftests/proc: Add KALLSYMS_QUERY_* ioctl tests
      https://git.kernel.org/vfs/vfs/c/0c6702d397e8

