Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796307953;
	b=PhtO2BNGLePyk3SjgVMDI3Jg2WKcyCE4+odY171mEAtSWlBt6nqoXQTnuW/Rt8fq72Xh
	 q5WlaqrfjkdvZoeuTp1D97SERoIYdIZB5jGWpQFINkS9XEMQHPcBSbRdFm9JMWBHKzcJK
	 2rRUsAdZkkQm7GnaGiKp3hMNwI+Cv9ZCRgwKAm+1x+siov9K4CBE5sFw1PyIPsnTkbGmK
	 7PhDn0yzM7/eVzctgwKaxlQ/48TViYgUFvIfOpozxATWwGYLfg+LR0dP/yrJ7m9mwkIF8
	 mK82XwkAIhCHPBjVv4NFXR+OmE+R6fVRNE1POf4xOp5YtzYlCKQHijsMTHj13qKiCjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
	b=BZQGb0r8byptyjxY86pVYHIj+BQbDRN/BMpxCnTxdtyZTJf8cx7R54FG3nsCLYhLIiL2
	 XH3RJ4QiyKXHp1Z3OZ2URb1AWZ+WP7WMzfQJtI78bE2X9cqA3tJH/UrkU9rn68lH+IGTU
	 omxH2schAfufWUXvXzIJYypfP3+DaS0mFRkSJSXfyzfXWxpb2tbQABixDxjK7gIST1ybL
	 KldEo0DHPIP1AD8AaOQdhitw3hUQ0iVt4zt/ljmWbAQLxY6S+TqekKR54XX84noL096pY
	 rDuHcnYj8wWLVdoUJTAqLmXPVyWSqwOctEbEuCF/WQNE48HTzYAE8RW2fu/eMgOtlkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=go2OZzh8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B2D606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 14:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=go2OZzh8
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5f67966adso6606917b3.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 06:25:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307952; cv=none;
        d=google.com; s=arc-20260327;
        b=CVq3PgIpUJhIxlVgoCv5s9Xih9hs/1MtfVKXq9ch9Auh4EFwk3d2T64JyXq+TXmxZL
         qlGLF8oCHi7Xgnc5hOEi24wIt5F52QK0omMDWlDuhZItbFtXjV8iIVruI/selRgVbj1u
         wXtys8mNActeDrMo8qaL5UhSf3YtJQAZ1+Foj4ND00yi9vZggwilWy3BQg9soFP97Ozc
         4ROGYP41NnEymH+wIXynUG+a+r1dahzoj0XNczYYEte4xebVnpIrHLjgnO2CLMCYMv9D
         fxIsu8lisNjX3k31eyEToGBbtGChy1Lld65pbssGzVnZxVC3EB1NlhMncVLpa+9HLh+B
         0JFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=j+aV24gwbtPtWKazSJWkYQSBsxUsLoCXhkVpDsHfsjavdzfzIdfFkB/7/g4dRCM9tC
         EWshmJuxUSC4ds5c5h218vkRl4EVL44UuiSr1OE0uIpbEX3uQR+TTzEMct61X447zFMQ
         eq3sWPEQcwzytXIA12MNMw5l3ToANEsIuKKpVivNS8nMtx8dawhQ8fOBzWsmFPiGdarS
         7HAEP0vyDyvxGk3RazHw9e0MjfiTDeE7WJzQNXg7ztLmdS6YFiqULvafjyohMhahTlB6
         91ukXZf6lRJ6GpEuXKNuJesIVT/hobbpSfllZFdh/SwZHNWeWLLqtFJHavz1xUQfCSw4
         gp7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307952; x=1796912752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
        b=go2OZzh8w2QegOsri23aQJSlacHoBl0OrBD7h1f3HX6uU6EVxXK/6+5TdhIfryFIsc
         xrDHDzl884ZvA5W6W4FNQ/Nz18/M8c1WnTD7PVjCgyGgaNSz9WjtHLQPS8fUGRRkxKYC
         X7speGUehfVdQKra52KgW0Zd9mEP2x0wc7YMSYJsi0/hlxDJRbY3gJNlxOfEPJCcPe4U
         B4qMsRRXH1ZhkUPfDn9LGA2TCWvlgoFl94U80h7evklGY6AHxJynzrOZ++wPrLHLyY1l
         pW2Nkxu4IhWEVLiejyRqB2AMreljRVob/JvnYzAZnBhfA5RszSk2NbQnP8GPpbQrlzPj
         Uf/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307952; x=1796912752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cKCeYuZVqmekpsZ6DKbXTtCk42rrllg0hhId41dV/3c=;
        b=S1Uvz5GzdPaMORenQ5uZLWFry4P1EExUJDWj+hglP8DseKklJHht37qe3U4Ft8sLRF
         yBGfZ9lqhGK0nY4zwjGSSfylRsS9QrOCqcybrYvQZz7MP+8AI4cvXdNk9bkmEv5hptYY
         0GGMqmopR4mvYFJx8pAwgLufa7M4cp1J3qGw3YIIoVpuMBG4OCw4RFPDcNadZjY6wrvD
         0lT02yvxHnYfsP2cS07f5fdMBUWS3zyKXzLKj4gu9Z24UN6qPI6HltnlPJuWdETKLO0q
         DuKIcHJktdcroubWss1snnmlmnfEraePqm8MpLoWQpYD1cEgTNjg5HivYM3+SIaFoq9G
         lKhQ==
X-Gm-Message-State: APuU4Z9GNRTBm8hZcfH4RA4tSjBXDEgozVKp7QXA6hZoNF0BVgzVwnlc
	+GVkYt8siHK9bHDwMdwjSgS2l9fE1Eepdj+rxMTjJ6TYhvUShyNlSlhtl7jYfTV2M84VFrGmjGj
	Fo7oWiBHPQ0zNWJsa78ToVqEm8nZ1NRnjJEl5beA=
X-Gm-Gg: AZFdTZdnDPFu5Kg2IWksYK+svsKoYVMJNUF9lJy4xUvVaEfChLg7woSVJ++OiOlA8ru
	J1ZJjEaPfuIlSWENsPx4PMsyIAiOZ3z/fYX5Na+TUIl42nSS/CZQ6f1AyfRiugsFcKJ3RBWAVp6
	DL3zreabIiEYiQt9AxQD2/E8EpFrayBV8aK7WCJqL01ORC1V+WON+QJ9Lw5pXw0UmUExHkGIVXc
	pJ/5Hr3Eqg59dtCkkZgFUI7X0+4pxXJAlR1nVzbNMXC9IUFk9WUjZIBuGT+9VNkHG+z5bcA8do1
	x1ljfX5qtSJBXA5+qoAAUe5cqoxqI+hpfRJtH7ytUxKd9X1TBzCs+Qrd/dB1T7YbyMgIADZfsgT
	5goEBiIaafy2XjOFJnJq+QppQ1wg8EOZlZuRN5po=
X-Received: by 2002:a05:690c:c15:b0:8b3:27b8:2bd2 with SMTP id
 00721157ae682-8b52042f569mr205429797b3.10.1796307951755; Thu, 03 Dec 2026
 06:25:51 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203134411.1092433-1-a.s.protopopov@gmail.com>
 <20261203134411.1092433-4-a.s.protopopov@gmail.com> <sashiko-outbox-247879@kernel.org>
In-Reply-To: <sashiko-outbox-247879@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 3 Dec 2026 15:25:40 +0100
X-Gm-Features: Aa3M54p3wg6uQJVgcSK9Cv-NDxkollMxGiBOuH3zHOZMljCRy7CvUqG8Ll0hkmg
Message-ID: <CAGn_itz2LN6GZk0gO5CpeZv9tSD912MeqZ_7ttxAeKsJWNyQAQ@mail.gmail.com>
Subject: Re: [PATCH v1 bpf-next 3/3] selftests/bpf: Test xattr kfuncs on the
 new sleepable inode hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:45=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/bpf: test_inode_xattr() fails on missing ACL or
>   fileattr support
> --
>
> commit 4210eebb6e4c6f13c9f673ce6c5fcebebb0b66cb
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks
>
> This commit adds the inode_xattr subtest to fs_kfuncs to exercise
> bpf_get_inode_xattr(), bpf_set_dentry_xattr(), and
> bpf_remove_dentry_xattr() on the new sleepable inode LSM hooks, along
> with verifier accept and reject tests for inode_copy_up.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c b/tools=
/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > index 43a26ec69a8e3..ad467c7663808 100644
> > --- a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > +++ b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > @@ -194,6 +202,102 @@ static void test_set_remove_xattr(void)
> >       remove(testfile);
> >  }
>
> [ ... ]
>
> > +     /* inode_set_acl, inode_remove_acl and inode_file_setattr change =
xattrs */
> > +     err =3D setxattr(file, "system.posix_acl_access", &acl, sizeof(ac=
l), 0);
> > +     if (ASSERT_OK(err, "set acl")) {
> > +             ASSERT_EQ(skel->data->set_acl_ret, 0, "set_acl_ret");
> > +             ASSERT_TRUE(has_bar(skel, file), "bar after set acl");
> > +
> > +             ASSERT_OK(removexattr(file, "system.posix_acl_access"), "=
remove acl");
> > +             ASSERT_EQ(skel->data->remove_acl_ret, 0, "remove_acl_ret"=
);
> > +             err =3D getxattr(file, skel->rodata->xattr_bar, NULL, 0);
> > +             ASSERT_TRUE(err =3D=3D -1 && errno =3D=3D ENODATA, "bar a=
fter remove acl");
> > +     }
> > +
> > +     if (ASSERT_OK(ioctl(fd, FS_IOC_GETFLAGS, &flags), "FS_IOC_GETFLAG=
S") &&
> > +         ASSERT_OK(ioctl(fd, FS_IOC_SETFLAGS, &flags), "FS_IOC_SETFLAG=
S")) {
> > +             ASSERT_EQ(skel->data->file_setattr_ret, 0, "file_setattr_=
ret");
> > +             ASSERT_TRUE(has_bar(skel, file), "bar after file setattr"=
);
> > +     }
>
> [Severity: Medium]
> Should test_inode_xattr() skip when POSIX ACLs or
> FS_IOC_GETFLAGS/FS_IOC_SETFLAGS are not supported on /tmp, instead of
> failing?
>
> tools/testing/selftests/bpf/config enables CONFIG_TMPFS and
> CONFIG_TMPFS_XATTR without CONFIG_TMPFS_POSIX_ACL, so on a tmpfs /tmp
> the initial xattr probe passes and setting system.posix_acl_access
> fails with EOPNOTSUPP.
>
> With CONFIG_FS_POSIX_ACL=3Dy on a filesystem without POSIX ACL support,
> vfs_set_acl() calls security_inode_set_acl() before set_posix_acl()
> returns -EOPNOTSUPP. That leaves security.bpf.bar set on file when the
> if block is skipped, leaking into the FS_IOC_SETFLAGS has_bar() check.
>
> Similarly, xattr-capable filesystems without fileattr_get/fileattr_set
> (such as 9p) return ENOTTY or EOPNOTSUPP from FS_IOC_GETFLAGS, failing
> ASSERT_OK() instead of calling test__skip().

NO, CI enables CONFIG_TMPFS_XATTR and CONFIG_TMPFS_POSIX_ACL for every arch=
.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203134411.10=
92433-1-a.s.protopopov@gmail.com?part=3D3
