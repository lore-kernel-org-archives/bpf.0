Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914076;
	b=DRofznjTePSRl5Ik9y2fidOUZe9TG2CNccOYAo5mcm8Z/qptTEnY6KIaMc3Soaj2urW7
	 fnADsuKQXKyPhBWfIdN19PGxRzS88ATSaRS1/CdO6/Be/1Mpo51J/e04houuBgl5p6ret
	 gBmgnuWodJGKNg+YbuiO0REpFhPAmgQdxhJSf/pDdkwj3SFoJwjRMpytu6vW6JIq+Dx9k
	 yCStu9CyHuNVAK6xuPrH4qPPNI7NWV6E/q1/vZb66wYJyRIth4Xj4hQzZuz13ZP8szFfO
	 DQ8HcQAQQ8grbC2NCWPtaV1QcC8GLvrwdQ8uo0LcnjA/2Mhgk7O1Tv4d5IuzAr9fNnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914076;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/oFBjBSzhzSFWVjEY9cfYdQ2jezyseqkci5P2Y+YKyg=;
	b=0ebokh7NXtWZPxVdBjTnRj87p79zYfTvMIPb6d21NEpxvFtwhV+9BdpInx72sRw9fer2
	 gwaodsZRrjd2aisNAVDXXpg6ZSa0elVk7MbWT5UcTLFhhxYYsHRGjj1vUshtw8iG24QPQ
	 LB++jMYKysGJIXyV8W6PjKjLOCmQVPNYTRbJNZ361soQx5/TR2AwAnKoyeJEIrn3ew2Zw
	 aSnVEyq9JNgrZR1dmnTMqJo6pipDQ2ErQAE5mUIHYYg8BipeK/YjD/EfwR+quglZ3yqAQ
	 HT0XX+J6PZLEVDAqkz4yyUFQuvh0kzRYtkW5kj2XdVD+zQC+jPL1SFOWY5X5HBuSk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7NFHigt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94969606A32E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 14:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7NFHigt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E49F1F00A07;
	Thu, 10 Dec 2026 14:47:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914076;
	bh=/oFBjBSzhzSFWVjEY9cfYdQ2jezyseqkci5P2Y+YKyg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b7NFHigtgivuo/bF6Z7lsujk6FjZsR9oycoB5Fv0gZo+lBCeZLjuMsp7tbmiuoewo
	 54l+XF+GBS2RkwZCeQYdz3Z0zIZixByhUYWphlN1maHPZUGRQCp3T18/wC5qNQqjhF
	 4RRdHWrBuv/6NeALPZxDnmIolMEr82CRBkkfJGmf7Tutdiy9CetRV562MYaG3Cnlqp
	 1B8/slujI9til0ApVYyg2gb6wWMU+PEtEjuy/PIYL2dOVDRrcc55FrOJ0qUx/wGEQk
	 J8YJLrEjmInInb87eqJHUmmtoDzrzjHRqOUXOoHGn63CRyUbeI7f/6+MjepIBzGkfP
	 u1LskKozDvsQA==
Message-ID: <sashiko-outbox-261346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH vfs.bpf 3/3] selftests/bpf: Test xattr kfuncs on new
 hooks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210140734.994655-4-a.s.protopopov@gmail.com>
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
 <20261210140734.994655-4-a.s.protopopov@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 14:47:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: test_inode_xattr() fails instead of skipping on
  ACL/ioctl
--

commit fbcf3636479e8a1d991bb9b375258f4bbd657813
Author: Anton Protopopov <a.s.protopopov@gmail.com>

selftests/bpf: Test xattr kfuncs on new hooks

This commit adds the inode_xattr subtest to fs_kfuncs to exercise
bpf_get_inode_xattr() and bpf_get_dentry_xattr() on inode_mkdir, inode_link,
inode_set_acl, inode_remove_acl, and inode_file_setattr, along with verifier
accept/reject tests for xattr kfuncs on inode_copy_up.

> diff --git a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c b/tools/t=
esting/selftests/bpf/prog_tests/fs_kfuncs.c
> index 43a26ec69a8e3..bc9af940bcd41 100644
> --- a/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c
> +++ b/tools/testing/selftests/bpf/prog_tests/fs_kfuncs.c

[ ... ]

> @@ -194,6 +202,98 @@ static void test_set_remove_xattr(void)
>  	remove(testfile);
>  }
> =20
> +static void test_inode_xattr(void)
> +{

[ ... ]

> +	/* The ACL and file_setattr hooks read the label of the file */
> +	memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
> +	err =3D setxattr(file, "system.posix_acl_access", &acl, sizeof(acl), 0);
> +	if (ASSERT_OK(err, "set acl")) {
> +		ASSERT_EQ(skel->data->set_acl_ret, sizeof(value_foo), "set_acl_ret");
> +		ASSERT_STREQ(skel->bss->read_value, value_foo, "set_acl_value");
> +
> +		memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
> +		ASSERT_OK(removexattr(file, "system.posix_acl_access"), "remove acl");
> +		ASSERT_EQ(skel->data->remove_acl_ret, sizeof(value_foo), "remove_acl_r=
et");
> +		ASSERT_STREQ(skel->bss->read_value, value_foo, "remove_acl_value");
> +	}
> +
> +	memset(skel->bss->read_value, 0, sizeof(skel->bss->read_value));
> +	if (ASSERT_OK(ioctl(fd, FS_IOC_GETFLAGS, &flags), "FS_IOC_GETFLAGS") &&
> +	    ASSERT_OK(ioctl(fd, FS_IOC_SETFLAGS, &flags), "FS_IOC_SETFLAGS")) {
> +		ASSERT_EQ(skel->data->file_setattr_ret, sizeof(value_foo), "file_setat=
tr_ret");
> +		ASSERT_STREQ(skel->bss->read_value, value_foo, "file_setattr_value");
> +	}

[Severity: Low]
Should test_inode_xattr() skip instead of failing when /tmp supports xattrs
but lacks POSIX ACL or fileattr ioctl support?

The base tools/testing/selftests/bpf/config enables CONFIG_TMPFS and
CONFIG_TMPFS_XATTR without CONFIG_TMPFS_POSIX_ACL, so on a tmpfs /tmp the
earlier security.bpf.foo check passes while setxattr() for
system.posix_acl_access fails with EOPNOTSUPP and trips ASSERT_OK().

Similarly, FS_IOC_GETFLAGS returns ENOTTY on xattr-capable filesystems that
do not implement inode_operations.fileattr_get (such as 9p), failing the
subtest instead of skipping.

Checking for EOPNOTSUPP / ENOTTY and calling test__skip() with a reason (and
adding CONFIG_TMPFS_POSIX_ACL=3Dy to tools/testing/selftests/bpf/config if
tmpfs ACL coverage is expected) would avoid false failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140734.9946=
55-1-a.s.protopopov@gmail.com?part=3D3
