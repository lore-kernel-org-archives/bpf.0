Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796911675;
	b=rlqExbXA3y/zrT17BbJzNddJhazdDZN06bD6GuaDZrSKkcpvdUJmjRjylOAh69k3pW4o
	 Hv8EMrZXR3y8P3zzcaWhfGBmhl7dBIkBUPbEoMZN2nfCgYgVoeVaIF8cvWO7BseUmTfqh
	 sQGkk0q2QyYhF+Xbsi72WJSZbx6/qGr0Mria3N0FM67k/1J0E+qsZz7MsO5J4gfLgDguL
	 8UA0OobKJ6/4FlHGKqJYbc0ko9AsqC0n/zU290y08heF3EeKoIhYZszLZxnJNbbTb1OZO
	 3u/8SBXv1oKa7dtAlCmnBiK9eJv+JfBmvf39Ru4dDiSF3wB/cAkOyGqMNNeykEwHH/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
	b=Ip88aF7Dyc/SxIE4gvJpBaZWYR2xKPHEpt00FuNdMNQ0xoE7xxvC8dWB46BYeU2jriHL
	 9ILrZYbPWjUmWy+1Oml6d9lizEWlipCok1cXMLM8bKSZtxZGl30NzSfbOZb2d0U4ehoi6
	 IolgjoNpZDluwIqAU1GMEgIP5CiHUFRdbX4ooQAkPfhUbVP+4ZZFGJHEOVNsW6+DdGzsh
	 NZzVqF5esgpFxDYBabw9p6Bu3O1F6m/aSzY4I2gwaVKkDMUiymWRUzQxEmvTVxWR5AziO
	 j2TBP+7XLzNpuvy5+nLOC8U5jeV1s1sFCLBU6xFlU+WLbSrdrXzsYp2LQtqdWxoI7RA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vco/KLV3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685A9606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 14:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vco/KLV3
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b51389f58cso6822117b3.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 06:07:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796911674; cv=none;
        d=google.com; s=arc-20260327;
        b=ohBA6kB8YfJq3xuMVnfTbbcmjUgpEC2JQvtdjzmAtEw6Epn1yxMalZe78lTysRNXdG
         ubm4aSyC8fFaqV9iq3UXMHhQLzPgZ0mfjh/oK86xVeZQgli+FPQn7r+/GJP4aBe1oZqS
         W8hhaSAoVds/pDQrekGpPdKIopVLsFW4mYZcmNmup4Db0vRzrLAAk3cXo2VRiCGL3ZM/
         SJHKCcl/H1YCMAHxoBppTWjbFXRA6gIq8ERren91U2L4OESSvMlu5WKGhCYUHaMiHxcc
         WvM86YJ0jX1kqkxwqcBPM5t0YuuBtMBnf4TFP3pfyGuXPl+N91tbr+kb29E7CDFEt4QH
         g12A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        fh=a94dmBMFmHLqTh+0MXa5/T2snZNY5XIrdS8mZtShw7Y=;
        b=cuQbIVlSWFVc+idZaJA+vT0fZ0Fi0zDkoKUqy1qxklX/SeQVnx0aSHVC3hvHBAhqU+
         Opn/N5T0aUgur59yAYMdVshKd8cqWMFjpIJLdO1cSc2YukXrrOSDWJbM9GVR2nmHPpvj
         e4axWCUGGxgwRa5c09dfBdYKpy4gB6FUQBIMYKKCOsrRvWQyifdv6k1t72x9jYTL/P2c
         0EKDFqrdmibHlZhBByLmZBnBidCwcOZlH0wP+DJEUAvEvHfy3cm7pK3UDG8vaDylLWgO
         MmUbfySCVBoXtY8m0IL58c9uHEHQ0QimuQDJ94qtt+loAaBHudxu7+ksA8B3bjlxKAbA
         HXyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911674; x=1797516474; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=vco/KLV3zWJiRK6h2SJeGC+FVa/liriJILuKFLfMAjYUXtLGpKjglQ8CAC8Y5oML4A
         cLufWgXgaFrtZrSaKBh244II/g3tVeV6Y7hTwINuit+CDiCCC/IcXRFOMC95QgWmNAkX
         thpykcvBQ6zYL9Ct78CjzlW37SaEXpkLh/r8my2ZnNYZ+S6Oxq7M/hNa9nulWdGAceKu
         iEw+k8/4YI4d5Smk982/MTH371cTLiV3JdEmRwGt19s2E27TDTE8IHFLfZDUxMSMDCW1
         gfIGczcMsM/KXgNqNtrEYrQxf0ImR+zDs7geb7VJCYfVPDuvvQc92q99kp5IWmYPqc+R
         U2Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911674; x=1797516474;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCr3agCCzRdE3qXQqEHETkhUb0oEg7UxMIw2tzOw9e8=;
        b=bJ0Y/zEeu7D6fUQjY1hQuhDKidxAQ0oUqFqCirQlNQk/8MpE2S9msnGBM2peQmFSd0
         ZQF1lDLSaM+Kz0+5s4ShjOLJEWFmA8jzYeYR+J90/Vuu9j1AIUacOLuhcVzGiMXKFWFv
         5xibCGtY3MiUSqKbTeQLA3qlZR7QK3+XaEqdJ4val2fByg2h51WLrOgQjEqnn+zMeFn7
         k4O1RMV7LBnL5n6xYzEoZfHX4pnNT/fs9OXig/ghRAEQBsg+Eq0Dvoupjqe8UAVzw0Ie
         dyYgSeYv01dmdknHjnkJ/FWuzpWIAsnIUBMGsGrftXTAqAzCSXqT4Z5ptHvBmWfAdWXj
         bgOg==
X-Forwarded-Encrypted: i=1; AL+hErGPV0fJrVo9F9NCVu89fXw5Yxmd9aXVpb9Ed9Bb8mrKtNNYyfZsHWQllCJAVXE4gJtf59I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ldaLSVrOBapVd81tOsWYm3v/6haleMlG6SgZ5mp9+MrPbjWEI
	du3TuE5z9EFWpxZoRByV52vDteEqXBFhFl8V6GvykZ4O68Fkm6kcjX6ffG55p73Gt22X/3eqLm5
	2DUQsqY5HTQLyoH7CFW9nPXbdWvYQI6M=
X-Gm-Gg: AZFdTZc2vUnAAQ3rSQKsxdsUDx/UQgy5SvWuW3AaC/w1Cd0Qk5Ph4bv7Kk1Ojv4FMJO
	gLOlkkam7Xiyd2mKSbszchROsmTmlj+g4U5J6iNqKKhNc47nb0KOVP0noOLJfeh9jjuJ9tfPqVa
	m3zGJsUKXMr3Ev6a622YQNq4HWm/5hqsQMk0OcqU1HYMOFZi6KktVZnjELFCoRsCdo6+L+Shb1m
	QrB1R4GhiLaDXtz/r8IC7rJNzCrQ3iNUbjBv/AvAdfUvB6VhhKgDlhg29CNeAv2QpNjUe+KDz/X
	YBhn3QYIT0pZ1V3NHwAMnvpXw+y1wPY8gzuQIuG3voXlvaGFYmZhd5sXT9uHfSHA+P0fLV0j/cH
	GGTzsfn73WPezKlZkdtbU+9EbUmJin0QqOz5sog==
X-Received: by 2002:a05:690c:e3c2:b0:8b3:90df:6264 with SMTP id
 00721157ae682-8b7358e7859mr26820457b3.1.1796911674391; Thu, 10 Dec 2026
 06:07:54 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205143944.45754-1-parri.andrea@gmail.com> <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
In-Reply-To: <20261210-gefertigt-teleobjektiv-tendieren-cf52429a26e7@brauner>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 10 Dec 2026 15:07:43 +0100
X-Gm-Features: Aa3M54py5V7Dx5Cv4pm7JncY_ANiUyU_fY0Guh9w6eS9ybDVyvggannDckmHXdg
Message-ID: <CAGn_itz6nf_LK=5PXADYESs0VqVfj9ObWQC9tNQSjsNfiB5-Ew@mail.gmail.com>
Subject: Re: [BUG] bpf: fs/xattr: bpf_set_dentry_xattr() hangs on path_link
 and on inode_getxattr from nfsd
To: Christian Brauner <brauner@kernel.org>
Cc: Andrea Parri <parri.andrea@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Jan Kara <jack@suse.cz>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, linux-fsdevel@vger.kernel.org, 
	bpf@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Sat, Dec 05, 2026 at 03:39:43PM +0100, Andrea Parri wrote:
> > On 7.4-rc5 and next-20261204 (x86_64), a sleepable BPF LSM program that
> > calls bpf_set_dentry_xattr() hangs the calling task in the two cases
> > below.
>
> Yes, that's a known problem. I've been describing that at LSFMM, at LPC
> and on the list multiple times now. We need a generic bpf solution for
> this to annotate locking contexts meaningfully.
>
> LSM hooks are called from all kinds of contexts. Whether the inode is
> locked when a hook runs isn't a property of the hook. It depends on the
> caller:
>
> * nfsd calls vfs_getxattr() with the inode lock held shared
> * getxattr(2) calls it without
> * in path_link the source can be the very directory that filename_create(=
) just locked
> * vfs_link() never locks a directory source because it fails with EPERM b=
efore that
>
> So with a BPF program like this loaded an unprivileged user gets an
> unkillable task that holds the inode lock of a directory forever with a
> single link() call.
>
> I warned about this.
>
> IOW, any kfunc that takes the inode lock from a hook has to know the
> locking context of every caller of that hook. A static list that
> guesses it based on the hook can't do that.
>
> d_inode_locked_hooks was already wrong in the other direction which is
> what 35d442ed1f86 ("bpf: fs/xattr: don't assume the inode is locked in
> path_unlink/path_rmdir") fixed. Fixing up the list for these two cases
> just means the next report will be about the next hook.
>
> I repeat: We need a proper solution for this.
>
> These are kfuncs so we're free to restrict them!
>
> bpf_set_dentry_xattr() and bpf_remove_dentry_xattr() should only be
> callable from an explicit list of hooks where the VFS guarantees the
> locking on every path the same way bpf_fs_kfuncs_filter() already does
> it for bpf_inode_init_xattr().
>
> Everything else gets rejected at load time.
>
> Song, or someone else on the BPF side, can you please take care of this?

Daniel and I will take a look, as we need some new hooks for shirudo,
and we will need bpf_set_dentry_xattr at some point soon.

(Related, I've just sent [1] which, hopefully, avoids locking from new
hooks we add by rejecting non-read-only kfuncs from them.)

  [1] https://lore.kernel.org/linux-fsdevel/20261210140734.994655-1-a.s.pro=
topopov@gmail.com/T/#t
