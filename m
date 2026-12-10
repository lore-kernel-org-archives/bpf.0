Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942109;
	b=ykt89raasGYamDbYoaFYXFQCF9nXVeXZ24301YNXhgMeRXfPShPcYphhyDZ37qfIK6V+
	 zd7dVRfjbp2bzUJvRoN1itr+gdz3ANsiaJx0I7OTSbbHIi7xYgid7ad/LkHbGY+nRVE0M
	 t313qX7MllkWIGJNgdS1pZDmv5bt0qZTCaBfTjfr0Pn9l+qk3qz6apgpP0U3PkpBODfha
	 SXBtHXzZxRgl/XhrfcAN8OLAj0fBJ/vZcfacw63AzSZAMI9TXxBf8OShK9650BNtHtpT2
	 A3QrCCzQS9TXPjoxPqoDmYmx5UWw4t28ksUyHOPsARCthcAkdo59VydVIMQEfoMIagQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942109;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l3zHzPWZzCHOMoDDfV0hnY1b6S5ZEBk7P3l8QQKDxbM=;
	b=omC0bB57H2MC/T4v08byOYOe12KouIZM8fgnV50jaDkTMXSIw/SNT7lW0b/UfPyBCp6X
	 tSymr0R9fsaHVq0/S8z/QJ0XPuSR4+OBb4OOr446KA9FZeEvLWHb0Qg+O21y64kVmj+9d
	 Bb+MzIPsuqKDUmNy1sZggHnvE4Omrwu3TemcewEMvqlt5DHRkT1Lnt2V5dcBscLEGWKyW
	 ZyLZ8mF78s52rkzEAppSPsuOR99SZ9UCez66djbF9ZUrJxgKx63vnzAbyUNNU4jzemfC0
	 ska2xOh8B8D+y5UPDQ7SDZrINvp/vZAk03JO3UrDFS4ePoqphdQ/XeANuyJRiY3cdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5D9GHNT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D6B606A32D;
	Thu, 10 Dec 2026 22:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5D9GHNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AAC1F00A04;
	Thu, 10 Dec 2026 22:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796942108;
	bh=l3zHzPWZzCHOMoDDfV0hnY1b6S5ZEBk7P3l8QQKDxbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b5D9GHNTW6fBJhQ0rng8UDlK6vuGZqhlfHoLDneWA58lv7XOV+quTpbkx0bW2q3EO
	 bDk6vXulYaH0By/08GSxLqnkakM4lo+xNbw+dJDqiD6m7XkR/KZjDmfO0p7EcxDaEa
	 ZSG/l6uIJkDpHpF/0DS8Ml5xqqelgor5hqbutYM6y4HPeiO7n8NTevArWjKii9+6AP
	 U7+toBFCmjfAOoTN9PRJf5gBw7ym8mnFVa0r6Owlpq4NEFXZ2DAmjmH7sTtwGtm3MV
	 TN1wL4YpXVWvQ6a+Qg2c4BUAg14Fp6k5M35es40OXZe3d9yb6NevwERUT5BMqmcp0R
	 p0ju/cFZUxl3w==
Date: Thu, 10 Dec 2026 23:34:58 +0100
From: Christian Brauner <brauner@kernel.org>
To: Samuel Wu <wusamuel@google.com>, 
	Andrii Nakryiko <andrii.nakryiko@gmail.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, pmladek@suse.com, 
	kernel-team@android.com, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
Message-ID: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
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
Content-Disposition: inline
In-Reply-To: <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>

On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> patch 2, would you be okay with the remaining non-bpf patches (patches
> 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> your ack?

That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
file_operations for exactly these ioctls and drops ->proc_ioctl() and
->proc_compat_ioctl() completely:

  7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
  340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")

So 4 and 5 don't build on top of it. Both commits are in the middle of
the procfs conversion so there's no small stable branch I could hand
out either.

Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
I'll take them through the vfs tree. The rest can go via bpf-next once
the kernel side is in mainline.
