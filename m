Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993577;
	b=rgHLvGVAxga41Okx1Ut2SBQBmnul2JKAoxX3Q0LIdRks2R1VeBN66Rsu/BosW6PjEfJC
	 AvFxoPfu3ezAgV+N7nEp5POHqrkaUxmNMD+UEqO26t39/9X7K0ng1rIzuC3dCmQIvuaZu
	 3u2SWTthW2U81nG6sQQdlVJXkTEkXqhjHOcb2WrWPmnC+6z37iZL46eXssjLBmPuCYEbD
	 nnTuEl8n1dz2QV7GKEhISXuTUPUYSAtwY745I8jg24G6U3GhhV0KcXKLNQ13bHeXREa8r
	 Q4gB31NA25dJ5iMtd7/W65pCuXQyRmzkDVl1/cQbB+5tGckKrcJzXkBSAu4bIVdJong==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
	b=vNR5dqTcKU9n2RhNkKlaNgX4xZsvUOPMuEmZd1sOONXZJcl3ip8MAIC17NcaijdchTgl
	 jH6bzE0bCjrZ/3QJgkYgRFNdIelpyTD3034Y0K+uecXemtrI/WccHypDelbgZpXkpydnj
	 FX51AIWHX9qI3u07wYlAQWPBw9swbHDnwrZM4pP0QhcuJfyMt4dpeBS8StdlPiSI79R+e
	 nz5OU5wyKbk8/BSY77Qxtjq/yPYNDmuUclVzCvJvuZ4fCnPYDlkJ67eRAp9N4cEl0fQtA
	 wl9h3pDh7CJ2muO9Vcr7feWG3I2m70yelcM9zVG8DvtiQ+XHH6F7frE5/u8nnumucAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8IFdTiF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F81606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I8IFdTiF
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b0d126f631so8058487b3.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:52:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796993576; cv=none;
        d=google.com; s=arc-20260327;
        b=bYW2hmHgUERzgedCnh6DSD8qatZLUzfW0W0QZ2r6ttscQliZhgt961Wv/2xJsv4YNq
         8zGsHaVFxxmUWWzup4B7y6a+ihbJcYcgznihrGi6RhQLtV5ouWtM/GXwu3Y5pmDtycpk
         s9Td3nDa5GyZEB0JgccPCZBPukWKRLf2efu+IYecuDTb6ZQVt2s55xKxGnY71/bzJarF
         26XdNvqB+kvBrgY30DX0lNXMfEisoKnn0yOpyJ+2Ux7BbUK2obu6bq7wBZanMFpx8JEz
         OK2I/fbX7GFH7F4LJgctPJx/G4Fsj2h1/fKwN+6/BkM7Z9iyAYSmY7086B9stENNsmIp
         zMdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
        fh=uA360uvxR9S0K/Y4Lovo7aIaGlBwzVBnnb2BKWupr/4=;
        b=kI6dj4EcNVP4TfeiTGsfA6EAUWrieH0QDdp2VKXUD6ev0N4PfLS8raIp2KkZNkA4s7
         02Ac61A9L9joj38vmsWjhIz0Au70/uK0v4QSsPsOVcooKau88+cf/+O1e2SrOlXRJ2SD
         DL/qZ/9Dw7x8YuDanaB1olDBuMJw6rW/vAJ7oKzp95gUnuD7is4jSABdd45GuEaM9Vnz
         wIgYw9gVq3tHZToehJlisf3+amVxvHU+GQ2LlJkKs7Sn94kH//A+4zdO1Fx1gUEp3/UX
         IBDhPstFZBOYe9yWDyJkseW21VtQHITytiIEFAkihJLfjh/L9J9xV5ZvKs0Zc75UZlkS
         Eouw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993576; x=1797598376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
        b=I8IFdTiFPQX8fpQPnOFupbf6gsJC2GbCeMGndr00mqQQ0TxxCfCIj+vgau9kjyspnq
         znuAjmCQdTznmfWnC93tdj+bIebgjDz9LZhi0WnRJt0n21T4gE240y+t3nf27fObMxan
         u4yjxr9sdntZgomT5WSTV+//9r0VPxr+PYbEOPSx7+EmqYusGGJF/My95qMuIc0XHrqz
         sb1yL/yOoBVrT2xUuD9f9uUwWAHBPLkkKMZ+oB6WtEnq2FLIBUZoQ/3Ed0VaspIvQViz
         wq0Q1sq4v8RIiIPdITD6m91IkU9AESafxrQ6N3eoBLBhMqJBNCkoC68ElzB3tswEl8px
         eSOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993576; x=1797598376;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lnv9Wg0YCxtda+RMLCe2Izn2Ncr4i8n+vTzk0xSt/9M=;
        b=k+3c1Q6CQLrXRSj5VldVPZ/juAwc13s358MRespnCS9p1QIZrct2yTbj5XHQZhPReD
         nN4kyDD4hVoS1P7CwJ1i00nQvTxk2u6eePqnP594Klr9rMjwApKC97F6tyLsWsn158Ez
         oxpEjoLzx0Z0zjjyYTl3OYDEa1Ql/8SeAFX579nDQmO8iRTq747iNZ71CLpcS8Vbqs5X
         ywBIM76tSnnnwUzrS3SqB+7G8iRyHypxhDMGQSg/zgovi38CIlSDZ2S8DizccdWHA5b9
         VdxWMRjb8awjU+Kj11oLvDNh3w94IA0Ca1KIkgaEyHj+89pqYrOEFqBtoyWq9moQchEV
         n2lA==
X-Gm-Message-State: AB4q+uHseaXE49RxzZdMO0DeZTCWLWz9qBLvI6TfsrTRhkaTyove7O8O
	sf83xIO7YL0v+3uCxhTGBCh3/z5pA0kdYkKmY1Jaf/Gb2ylQufNu9UdYJrT6pNSTD4yoPz8NQMM
	qtDnKno4YCr8O7Q1B6OWFnRahidPkfcw=
X-Gm-Gg: AZFdTZfKwanHNnrM2aPHRLSMeh8FN+9i4AdIE9+gGSZMsVSaHxZEHR9iUW5hj+ubEHJ
	E0uvAvudpQWojYu/fj8LHzY7JhEQlFGvt1OdxoYsX0zs5xIVVt1HWyInDcw7HeLAtISNgjdXSow
	+oPGR7DBNGwJN2X5JFIzoHDu78ksZYxmF0N3jxbQ4ffobBLAwWtgS+mMphMWMOqIIxQc2AdYjQu
	JP88AOQH3FPPafyJ/kjD1JxgBbrs4Tuzq2pRKxhx5lr62H758k9WTvyOIFSzSnwB3+IWr3GXg6m
	CHmAR7UuSJyo6S1T3OsNZg09MrqEc9BXEQ5aH7+c8/Lb4z7pokLvoP7kDVWR04iVitEblTn+bl5
	83+NZs9zodV1Bsl+HB6gHQu1bk0HxuvsEUJi7E0Mnuz21a4cUsbyheDRvzLk=
X-Received: by 2002:a05:690c:300a:b0:8b3:2b8:856 with SMTP id
 00721157ae682-8b75eb2fde3mr15177407b3.68.1796993575518; Fri, 11 Dec 2026
 04:52:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
 <20261210140734.994655-4-a.s.protopopov@gmail.com> <sashiko-outbox-261346@kernel.org>
In-Reply-To: <sashiko-outbox-261346@kernel.org>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Fri, 11 Dec 2026 13:52:43 +0100
X-Gm-Features: Aa3M54rrfQTCgoGyzhoXqKWXAuX73i78agp7A9GHYamrv7Y6Mk_w35mbbX4oUdA
Message-ID: <CAGn_itxt857kbomG5eD86K6HNK=7Bi8YFi0B+LkviB+igvYfyA@mail.gmail.com>
Subject: Re: [PATCH vfs.bpf 3/3] selftests/bpf: Test xattr kfuncs on new hooks
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:47=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: test_inode_xattr() fails instead of skipping on
>   ACL/ioctl
> --
>
> commit fbcf3636479e8a1d991bb9b375258f4bbd657813
> Author: Anton Protopopov <a.s.protopopov@gmail.com>
>
> selftests/bpf: Test xattr kfuncs on new hooks
>
> This commit adds the inode_xattr subtest to fs_kfuncs to exercise
> bpf_get_inode_xattr() and bpf_get_dentry_xattr() on inode_mkdir, inode_li=
nk,
> inode_set_acl, inode_remove_acl, and inode_file_setattr, along with verif=
ier
> accept/reject tests for xattr kfuncs on inode_copy_up.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c b/tools=
/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > index 43a26ec69a8e3..bc9af940bcd41 100644
> > --- a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> > +++ b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
>
> [ ... ]
>
> > @@ -194,6 +202,98 @@ static void test_set_remove_xattr(void)
> >       remove(testfile);
> >  }
> >
> > +static void test_inode_xattr(void)
> > +{
>
> [ ... ]
>
> > +     /* The ACL and file_setattr hooks read the label of the file */
> > +     memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
> > +     err =3D setxattr(file, "system.posix_acl_access", &acl, sizeof(ac=
l), 0);
> > +     if (ASSERT_OK(err, "set acl")) {
> > +             ASSERT_EQ(skel->data->set_acl_ret, sizeof(value_foo), "se=
t_acl_ret");
> > +             ASSERT_STREQ(skel->bss->read_value, value_foo, "set_acl_v=
alue");
> > +
> > +             memset(skel->bss->read_value, 0, sizeof(skel->bss->read_v=
alue));
> > +             ASSERT_OK(removexattr(file, "system.posix_acl_access"), "=
remove acl");
> > +             ASSERT_EQ(skel->data->remove_acl_ret, sizeof(value_foo), =
"remove_acl_ret");
> > +             ASSERT_STREQ(skel->bss->read_value, value_foo, "remove_ac=
l_value");
> > +     }
> > +
> > +     memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
> > +     if (ASSERT_OK(ioctl(fd, FS_IOC_GETFLAGS, &flags), "FS_IOC_GETFLAG=
S") &&
> > +         ASSERT_OK(ioctl(fd, FS_IOC_SETFLAGS, &flags), "FS_IOC_SETFLAG=
S")) {
> > +             ASSERT_EQ(skel->data->file_setattr_ret, sizeof(value_foo)=
, "file_setattr_ret");
> > +             ASSERT_STREQ(skel->bss->read_value, value_foo, "file_seta=
ttr_value");
> > +     }
>
> [Severity: Low]
> Should test_inode_xattr() skip instead of failing when /tmp supports xatt=
rs
> but lacks POSIX ACL or fileattr ioctl support?
>
> The base tools/testing/selftests/bpf/config enables CONFIG_TMPFS and
> CONFIG_TMPFS_XATTR without CONFIG_TMPFS_POSIX_ACL, so on a tmpfs /tmp the
> earlier security.bpf.foo check passes while setxattr() for
> system.posix_acl_access fails with EOPNOTSUPP and trips ASSERT_OK().
>
> Similarly, FS_IOC_GETFLAGS returns ENOTTY on xattr-capable filesystems th=
at
> do not implement inode_operations.fileattr_get (such as 9p), failing the
> subtest instead of skipping.
>
> Checking for EOPNOTSUPP / ENOTTY and calling test__skip() with a reason (=
and
> adding CONFIG_TMPFS_POSIX_ACL=3Dy to tools/testing/selftests/bpf/config i=
f
> tmpfs ACL coverage is expected) would avoid false failures.

This is always enabled in CI.

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140734.99=
4655-1-a.s.protopopov@gmail.com?part=3D3
