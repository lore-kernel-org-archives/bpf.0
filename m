Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912463;
	b=YYDawg7qiEk68uxreODvFamyPJqcFnDmc8ZIaqvNOp2otVxl3E+wdqf+WyL/cIDmeXwP
	 n9tsmGE90fNnNVtrRU0Fy5K+iIizL+Jj+wxRPNQkcXqFB4bbOHutRU3ZY8xGSVfjU2Sx3
	 DQOtqK3+ozky+J+c62Z+bsXg/W+sGd4dG6FsNVAvBa18omIEOaYgLMAZsQP8em/BjLy1o
	 ch1Lt2BCfE6pOvO1Y5cFhQ6LbjrlQoJEeAW9mWL3mydyOKhqmL9pns2bxq0VzCEfJME1r
	 oVxkBwaaVKEp3oseJbmx2G0BNsQOednDQRfvRyGmPF8qLyKf9eCtaJ81Hsq01KiECCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NVdyj3lLDZ8B/2KQtjRmltVU/8E6TgY9ep/GDZZDfYA=;
	b=fFzwu50ZOY45y8oHfhd50d+L7V6621ptYARX7c/r1FF2RSU38cTv/deGIu8CLdhbY7yW
	 EusbsrrMTKDPF/craPE+WmRX9MvPpg3nRW4yhWrF0MEad4BrLW8vNXzMlVZaqTxCjHeFW
	 KcwsC9GheqqGQJMcoLp6ag8G0S/sOF5I6dyPix6HSvsnROQNihbAvualzz8nLqBbrj4oM
	 2eo5Fi4LQ73zSu8CNAOTPpFLKAOm5LjIxcExdFlYrbulbmaqRSn3V9e9ARdk1W88QRF8y
	 ScxAvRnTbSKF71zCTLnankIBqjmQO5AGj4NQ2+fVDMcpObIh1IhJUVFWriJmdheWKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUoNhmRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67AFB606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 14:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUoNhmRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8E5C1F00936;
	Thu, 10 Dec 2026 14:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912463;
	bh=NVdyj3lLDZ8B/2KQtjRmltVU/8E6TgY9ep/GDZZDfYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GUoNhmRzk7o5fIyvd/aQtLxdoZo5+IOj5pafe0jOc9rYob3Dl8VY+jIkWkqq2QIGq
	 eCO/WMDuB9UUIlHJoWJEdj8TmaUZWocYZevqPAhw9CcxJfbz5Omk0p5Zr9pCwG53uI
	 GQ2Ufjer4iUArWU0ZZp3ip7UpyXZviP6eyB3/Furf/dST69woarwAxLlrPUZr0rR0y
	 2ccJNFcmn8HV8m0sxcMwPP/SDHQmEMF44I47Hrw7QJkNVDMfTZI9ib/+K8F4bwZo1S
	 iYAtuwgB9PEtA2Kty48hWLGL7RHBLj7yX3j2pDWiXHfFIz6vK12ZH4oxzt/NnhaPeT
	 MZIG1QxDjGpwQ==
Message-ID: <sashiko-outbox-261260@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH vfs.bpf 1/3] bpf: Let sleepable LSM programs read xattrs
 on more hooks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anton Protopopov" <a.s.protopopov@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210140734.994655-2-a.s.protopopov@gmail.com>
References: <20261210140734.994655-1-a.s.protopopov@gmail.com>
 <20261210140734.994655-2-a.s.protopopov@gmail.com>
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
Date: Thu, 10 Dec 2026 14:21:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] bpf: eCryptfs xattr reads deadlock on newly sleepable LSM hooks
- [High] bpf: overlayfs xattr reads bypass read_only_lsm_hooks via
  inode_getxattr
- [High] bpf: read-only LSM hooks leave bpf_copy_from_user*() unfiltered
- [Medium] bpf: bpf_fs_kfuncs_filter() breaks non-sleepable LSM async
  callbacks
- [Low] bpf: bpf_lsm_func_proto() needlessly blocks non-sleepable
  bpf_get_stack()
--

commit 6a5ec40a6421b0ab29c5a86426c7d0e37a177598
Author: Anton Protopopov <a.s.protopopov@gmail.com>

bpf: Let sleepable LSM programs read xattrs on more hooks

This commit adds six inode LSM hooks to sleepable_lsm_hooks so sleepable
LSM programs can read xattrs on them, and introduces read_only_lsm_hooks
to block locking filesystem kfuncs, IMA hash helpers, file dynptrs, and
stack helpers on those hooks.

> diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
> index 35ccd98a4de64..7f2bd909ddc50 100644
> --- a/fs/bpf_fs_kfuncs.c
> +++ b/fs/bpf_fs_kfuncs.c

[ ... ]

> @@ -539,8 +546,12 @@ static int bpf_fs_kfuncs_filter(const struct bpf_pro=
g *prog, u32 kfunc_id)
>  			return -EACCES;
>  		return 0;
>  	}
> -	if (prog->type =3D=3D BPF_PROG_TYPE_LSM)
> +	if (prog->type =3D=3D BPF_PROG_TYPE_LSM) {
> +		if (btf_id_set_contains(&bpf_fs_kfunc_locking_ids, kfunc_id) &&
> +		    bpf_lsm_is_read_only_hook(prog))
> +			return -EACCES;
>  		return 0;
> +	}

[Severity: Medium]
Should this check prog->sleepable like common_kfunc_filter() and
bpf_lsm_func_proto() do?

All three kfuncs in bpf_fs_kfunc_locking_ids are KF_SLEEPABLE, so a
non-sleepable LSM program cannot call them synchronously in the hook body,
but it can call them from an async bpf_wq or bpf_task_work callback that
runs outside the LSM hook without holding the caller's locks.  Omitting
prog->sleepable causes a verifier regression (-EACCES) for previously
accepted non-sleepable LSM programs on these six hooks that offload calls
such as bpf_real_data_inode() to async callbacks.

[ ... ]

> diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> index f58dce888ff4a..9e92fa6b342af 100644
> --- a/kernel/bpf/bpf_lsm.c
> +++ b/kernel/bpf/bpf_lsm.c

[ ... ]

> @@ -300,6 +301,11 @@ bpf_lsm_func_proto(enum bpf_func_id func_id, const s=
truct bpf_prog *prog)
>  			return &bpf_unlocked_sk_getsockopt_proto;
>  		return NULL;
>  #endif
> +	case BPF_FUNC_get_stack:
> +	case BPF_FUNC_get_task_stack:
> +		if (prog->sleepable && bpf_lsm_is_read_only_hook(prog))
> +			return NULL;
> +		fallthrough;
>  	default:
>  		return tracing_prog_func_proto(func_id, prog);
>  	}

[Severity: Low]
Does BPF_FUNC_get_stack need to be blocked here?

Unlike BPF_FUNC_get_task_stack, LSM programs do not use a sleepable
bpf_get_stack() variant: tracing_prog_func_proto() ->
raw_tp_prog_func_proto() always returns bpf_get_stack_proto_raw_tp, which
calls __bpf_get_stack(..., false /* !may_fault */).  It never sleeps,
never calls __kernel_read(), and never takes an inode lock, so dropping
case BPF_FUNC_get_stack: and updating the commit message and comment to
refer only to bpf_get_task_stack() would avoid needlessly rejecting
bpf_get_stack() on these hooks.

[ ... ]

> @@ -333,18 +339,24 @@ BTF_ID(func, bpf_lsm_file_open)
>  BTF_ID(func, bpf_lsm_file_post_open)
>  BTF_ID(func, bpf_lsm_file_receive)
> =20
> +BTF_ID(func, bpf_lsm_inode_copy_up)
>  BTF_ID(func, bpf_lsm_inode_create)
> +BTF_ID(func, bpf_lsm_inode_file_setattr)
>  BTF_ID(func, bpf_lsm_inode_free_security)
>  BTF_ID(func, bpf_lsm_inode_getattr)
>  BTF_ID(func, bpf_lsm_inode_getxattr)
> +BTF_ID(func, bpf_lsm_inode_link)
> +BTF_ID(func, bpf_lsm_inode_mkdir)
>  BTF_ID(func, bpf_lsm_inode_mknod)
>  BTF_ID(func, bpf_lsm_inode_need_killpriv)
>  BTF_ID(func, bpf_lsm_inode_post_setxattr)
>  BTF_ID(func, bpf_lsm_inode_post_removexattr)
>  BTF_ID(func, bpf_lsm_inode_readlink)
> +BTF_ID(func, bpf_lsm_inode_remove_acl)
>  BTF_ID(func, bpf_lsm_inode_removexattr)
>  BTF_ID(func, bpf_lsm_inode_rename)
>  BTF_ID(func, bpf_lsm_inode_rmdir)
> +BTF_ID(func, bpf_lsm_inode_set_acl)
>  BTF_ID(func, bpf_lsm_inode_setattr)
>  BTF_ID(func, bpf_lsm_inode_setxattr)
>  BTF_ID(func, bpf_lsm_inode_symlink)

[Severity: High]
Can reading an xattr via bpf_get_file_xattr() or bpf_get_dentry_xattr() on
these hooks self-deadlock on eCryptfs?

On eCryptfs, __vfs_getxattr() dispatches through ecryptfs_xattr_get() ->
ecryptfs_getxattr_lower(), which unconditionally acquires exclusive
inode_lock(lower_inode).  When updating an ACL or fileattr on an eCryptfs
file (for example, when a sleepable LSM program inspects the calling
binary's label via bpf_get_task_exe_file(current) and
bpf_get_file_xattr()), lower_inode->i_rwsem is already held exclusively:

ecryptfs_set_acl()
  vfs_set_acl(&nop_mnt_idmap, lower_dentry, ...)
    inode_lock(lower_inode)
    security_inode_set_acl()
      bpf_lsm_inode_set_acl()
        bpf_get_file_xattr()
          __vfs_getxattr()
            ecryptfs_getxattr_lower()
              inode_lock(lower_inode)  <-- self-deadlock

This permanently hangs the task in TASK_UNINTERRUPTIBLE state while
holding exclusive inode locks on both the eCryptfs inode and its lower
inode (and two threads locking different lower inodes while reading each
other's eCryptfs xattrs can also ABBA-deadlock).

[ ... ]

> +BTF_SET_START(read_only_lsm_hooks)
> +BTF_ID(func, bpf_lsm_inode_copy_up)
> +BTF_ID(func, bpf_lsm_inode_file_setattr)
> +BTF_ID(func, bpf_lsm_inode_link)
> +BTF_ID(func, bpf_lsm_inode_mkdir)
> +BTF_ID(func, bpf_lsm_inode_remove_acl)
> +BTF_ID(func, bpf_lsm_inode_set_acl)
> +BTF_SET_END(read_only_lsm_hooks)

[Severity: High]
Can overlayfs xattr reads bypass read_only_lsm_hooks by re-entering
bpf_lsm_inode_getxattr?

When a program on one of these hooks calls bpf_get_dentry_xattr() or
bpf_get_file_xattr() on an overlayfs dentry or file (always the case for
inode_copy_up), __vfs_getxattr() reaches ovl_xattr_get(), which calls
vfs_getxattr() rather than __vfs_getxattr().  That synchronously invokes
security_inode_getxattr() while the outer hook's locks (OVL_I(inode)->lock,
inode->i_rwsem, or IMA iint->mutex) are still held:

ovl_copy_up_start()
  mutex_lock(&OVL_I(inode)->lock)
  security_inode_copy_up()
    bpf_lsm_inode_copy_up()
      bpf_get_dentry_xattr()
        ovl_xattr_get()
          vfs_getxattr()
            security_inode_getxattr()
              bpf_lsm_inode_getxattr()  <-- not in read_only_lsm_hooks
                bpf_real_data_inode()   <-- self-deadlock on ovl lock

Because bpf_prog_check_recur() returns false for BPF_PROG_TYPE_LSM and
bpf_lsm_inode_getxattr is in sleepable_lsm_hooks but not in
read_only_lsm_hooks, a sleepable program on inode_getxattr can call the
blocked setters, bpf_real_data_inode(), or IMA hash helpers and
self-deadlock on the outer hook's locks.

[ ... ]

> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> index 58e357302850e..3b0e1f9208d78 100644
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c

[ ... ]

> @@ -5247,9 +5248,20 @@ BTF_ID_FLAGS(func, bpf_dynptr_file_discard, KF_REL=
EASE)
>  BTF_ID_FLAGS(func, bpf_timer_cancel_async)
>  BTF_KFUNCS_END(common_btf_ids)
> =20
> +BTF_ID_LIST_SINGLE(bpf_dynptr_from_file_ids, func, bpf_dynptr_from_file)
> +
> +static int common_kfunc_filter(const struct bpf_prog *prog, u32 kfunc_id)
> +{
> +	if (kfunc_id =3D=3D bpf_dynptr_from_file_ids[0] && prog->sleepable &&
> +	    bpf_lsm_is_read_only_hook(prog))
> +		return -EACCES;
> +	return 0;
> +}

[Severity: High]
Can the unfiltered sleepable bpf_copy_from_user*() kfuncs and helpers
still deadlock on lower_inode->i_rwsem from read_only_lsm_hooks?

common_kfunc_filter() blocks only bpf_dynptr_from_file(), leaving all
eight KF_SLEEPABLE bpf_copy_from_user*() kfuncs in common_btf_ids allowed,
and bpf_lsm_func_proto() likewise leaves BPF_FUNC_copy_from_user and
BPF_FUNC_copy_from_user_task allowed on sleepable read_only_lsm_hooks.
When a program on inode_set_acl, inode_remove_acl, or inode_file_setattr
faults on a non-resident page of an eCryptfs mapping backed by XFS (or
OrangeFS), the page fault reads the lower file via kernel_read() and
self-deadlocks on lower_inode->i_rwsem:

ecryptfs_set_acl()
  vfs_set_acl(&nop_mnt_idmap, lower_dentry, ...)
    inode_lock(lower_inode)
    security_inode_set_acl()
      bpf_lsm_inode_set_acl()
        bpf_copy_from_user*()
          filemap_fault()
            ecryptfs_read_folio()
              ecryptfs_read_lower()
                kernel_read(lower_file, ...)
                  xfs_file_buffered_read()
                    xfs_ilock_iocb(..., XFS_IOLOCK_SHARED)  <-- deadlock

Faulting on a FUSE mapping or userfaultfd inside bpf_copy_from_user*()
while holding exclusive inode_lock(), OVL_I(inode)->lock, or IMA
iint->mutex also lets userspace indefinitely stall or ABBA-deadlock those
locks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210140734.9946=
55-1-a.s.protopopov@gmail.com?part=3D1
