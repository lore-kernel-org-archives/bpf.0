Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222121;
	b=hSgtItnLEjCyOY2gDQdz+HQVVNPHsFSt4ua5wRq3toNRSwY+r/JH1cPrB5CCGOqbhlx5
	 Pv48IIADaSuFdcBoXWsJfHnrhiRVdIepfEVvm6+lneEXSilu5Lie/eJY0/PQtj4xeiPhK
	 hqbtss8+HUxYs//UysnHIocuk5aB97P+7oSXC67ciLb3nFg56E6C56s+Z2+GZSpGrU8/K
	 wYOb4EH5f7CckHfiDGOM+gcCDW2achrEf2EqvWfD9HQnrYK+5l9RLpGnSxxhfSsrWcJig
	 PTZTj3J/sjC60w3ZeIGs5GVIcMSJdPuL8M/hfROde3E43tw8S8aPSt+XPlnvRfkhy5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sJ6KqoFmXCL6w+SAvIuue9cTfShmLv0oXyPFJ+g7HWA=;
	b=qiB9i3IegzeKDMq6cva8o+dKxuv7GhK541yoqOaMjRrEeFJ/qRt7NujT+CG3Hocz9X9l
	 GnunZqLcGkcuRadHCcGIqriGPCWRkekxq2n00m+1nZrc/q8+h6mrKFiydhqJFvAkfyjt4
	 kwrSb/ybvjIj83LGD2kT1fuKeACv7xP3JqExKG5crqMHrdxPRSJ8sTJkRa20MQ2x8WzuD
	 9w0IL01zRYhp8EqID7Y5S6v268qXja4w9pOjFFBQeWe3x0IqcO4Rudbo9fV5wqeuGP4BQ
	 x9Qp1lT53hXkjr9B1LLGifcqdTb4ipPp00n8RoK+VPpC5vc43eUb/KfgmjUwhrjAG9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDI2CChW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD6F606A322;
	Wed,  2 Dec 2026 14:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDI2CChW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C4B01F00923;
	Wed,  2 Dec 2026 14:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222120;
	bh=sJ6KqoFmXCL6w+SAvIuue9cTfShmLv0oXyPFJ+g7HWA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lDI2CChWJrkuYnvsj2u5eb0IH41Tyou5Q3EAbbXmIfWH/Jc2Kg7bZ8v1xbmWK0Xbp
	 WCxw4LqSAvjiBmSd1IQcjoAPvl8UHskxx6gKvLrwcnlKo/MbUEGYZnYyTDlZXagSNo
	 vv7H6b2Zhh2aj99RK7kjqGVWKhi6eXwVUL0yPnYgM3F6RILWSlRtbtMQHLSekjZT4v
	 /+C1weErenjOSgWAY18O3v7UkeSJls5yQoLuLng5rpALrhEPcin0/cd5Vho6w83Cqi
	 aMm0cNAOgyRGbm6WcFZsq7rJke4RVOzedymSmh+V1RIEiNvqtOJVEu9HxviN0RNRol
	 +A2peLBFjVFQw==
Date: Wed, 2 Dec 2026 15:35:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: Anastasios Papagiannis <tasos.papagiannnis@gmail.com>, 
	linux-security-module@vger.kernel.org
Cc: bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com, 
	viro@zeniv.linux.org.uk, jack@suse.cz, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, kpsingh@kernel.org, matt@bobrowski.net, eddyz87@gmail.com
Subject: Re: [RFC PATCH 0/2] security: Add pre-lookup pathname open check
Message-ID: <20261202-funkhaus-bernhardiner-gedreht-d212d37a1254@brauner>
References: <20261120094820.11929-1-tasos.papagiannnis@gmail.com>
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
In-Reply-To: <20261120094820.11929-1-tasos.papagiannnis@gmail.com>

On Fri, Nov 20, 2026 at 11:48:18AM +0200, Anastasios Papagiannis wrote:
> Some security policies need to inspect the original open pathname, for
> example to report or block suspected path traversal attempts. A resolved
> pathname no longer preserves components such as "..", and requests that
> fail lookup may never reach a hook exposing the resolved target.

That's really weird. The string doesn't tell you at all what gets
opened. The hook only sees the string userspace passed in. Symlink
bodies, magic links like /proc/self/fd/N and mount crossings all happen
after it ran.

The raw_symlink test illustrates that. The hook sees "./alias", not
"target". So a ".." filter is bypassed by a symlink whose target
contains "..", and bind mounts make the same file reachable under any
number of names.

Whatever the policy infers about where the string leads can also change
through a concurrent rename or mount before we walk it.

If you want to keep a lookup from escaping a directory that's
RESOLVE_BENEATH or RESOLVE_IN_ROOT. They check ".." during the walk on
the actual dentries, fail with -EAGAIN if a rename or mount raced with
it and also cover absolute symlinks and magic links.

> BPF LSM programs can inspect these arguments and reject requests before
> file creation or truncation.

You can already do that on the object? security_path_mknod() and
security_inode_create() run before we create the file and
security_file_open() runs before we truncate it.

This also puts an LSM call into path_init() which every lookup goes
through and grows struct nameidata for all of them and calls the hook up
to 3 times per open: RCU walk, ref-walk, LOOKUP_REVAL. So it also makes
LOOKUP_RCU and the -ECHILD retry part of an LSM interface. That VFS
guts, so no.

Tetragon already gets the name from its probes and that's fine for
observability. I don't want LSM hooks used as a tracing interface for
names? That seems very misguided.
