Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398981;
	b=b7EnyWelxWN3O8EfKJFWw4xIMGypRAht2Aha4grsNmDca/En3IXvXljwPN40G0hz+Dwk
	 zrykJIHLt9DPsuUrJnHo+5yNiRyCtjWC3e030uw7ddZFbVJlgsbAkIFki5ZZ/SAtFKrD9
	 5dJuSZksaFht/4WCSz/gk8u9FjRa7UHGGAKIj7nHOUx/zcO/gBID21EW0CbqorCx9wZ19
	 pUzQKgd/PSY2DDTkPYCIUGxNpiccSa+ITZYcDoo0g+U4SpmuoQHDmq6kboF2K3TPk8ZyT
	 +yXWahJ7aEVJH4dn8UtwYVvk4dLCZ1/ZU2AuQ8AunMqWmUYa5f20C2Iipa26VnGYE4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rlPXek5gVqPHRGw0vtUWHSWUdE1Df/a+AR0fE5fLb+k=;
	b=Ilqy0w3pibEtyj6YHRI71ttvuTz5kpCwtzBTnvWZEtthfhF9WzIKrk2XnZGOLBh/EElZ
	 LqCcUrn215EByx4YJVbFFrJU5oH5IjGBiz361ea5VGHj7cpPklJK2EQ8BxSQ/WNc5GPTP
	 oikKgg+lscZOhz3Ag/lBJ5y8t15urhxFHc7ZUeV2+ZxJ1ozriBGB3O4bNHqLPYRD4V6uI
	 UmfyR3LE0Cm4TBn2jCWPtPZlpBQDtSEExbwfSYlVaMD33iOb65mFNfvj4d6Twp2iKYDDL
	 S5ZSKqrO0OSqzYfJi3lBEYhl3MLBiCah2rfJtCXOKwNLLaHjL+U7CvO10DkW79EBgQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dp9Vij0t;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FBC606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 15:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89FBC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dp9Vij0t
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so10620545e9.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 07:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398980; x=1797003780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlPXek5gVqPHRGw0vtUWHSWUdE1Df/a+AR0fE5fLb+k=;
        b=dp9Vij0tDoPzZtDNi07PQnyw0qasBn80FqC+auJn1tevGaH+98fSunxvzNo9jlTXZ5
         viA1uzG0tRey8/BoQp34RiB1p6X/920qpL7GEj/drJQ/wum7vArsZt+ErtmAXFcU+g07
         BAx6oJdTJFoby3HJ1hxTj9H/ZLIBhmdBStytnkCjMXsC3pUEH2ZvW8+tl93PTsAW3LFG
         yozMrsvpFPj76RsKGimtXnHU1+h6rNo6TtySRU1arotlsX7q14Q9XCJLM0w9wW15BfGd
         6N7R/20fneGO6uh6tydvxtASgBbMAfox1tTmBvkLxptmKvGLVULPLfbn911YifjZ6F3V
         ESJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398980; x=1797003780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlPXek5gVqPHRGw0vtUWHSWUdE1Df/a+AR0fE5fLb+k=;
        b=Y/eBjRPNVj2sePUKikMctKXRAwXCOvP2qTJN5x13/RIakxmV1jMVED/RMmpg3fOC6i
         V2QqoINwBfhtJaFjtPZy/kdXwA8WRyKQC0r16m0SEQd3WpLPih1kVo8mkSbJPfsm1UPo
         oP6kH7d/KHkS+RQrjXsr/dCW0Kqvo2l7wnJ7R1Gg35Y9ulqNqrX3roUVMRqNRf9OCWE/
         d0ku0+4BQ8Jxtb1WN7F975p6z+W6klrbUw7uHb+Q0iOwRw8CglYI0A+ZfF9h+tsg3MUp
         OpiptFucklfqx88qw0LrR7cRFnE2BiaEtjD3OFLM2j8dm7n9Wc0Fqf0uotNWv9EZ1PPG
         CtSA==
X-Forwarded-Encrypted: i=1; AL+hErEAZWNVv5kobRpzq09orgkxfrIMWkfk5jxlfARQRJzen7KRv66DAjCIgScU9ni/ukqe5GM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ePRHnqHdveKJcaGklM9YmsfSlyV4H8g88dJYzOCo++Nof9JFy
	20maKch56xcjtAEEpObRlDvKuIM44aFHK6iv9I7uHfZzb81mGcRyV7jW
X-Gm-Gg: AZFdTZeBZOqK0sy1GOphLekaXL/jfGk0djcGIKvNRbN2r6mBCw/DA32X9g3krslQgV9
	pIc+5qdhAPbVnQQ7FHP9LFAUOQqXTqtmQ9cnkujmAWald77ZDseAmagcMya12WsUCgUCzVRZ/l5
	8e4wynIx/MbKUduMlQyVVU1/t8nfXvZ4McyBEMRfTboShlxG9uYxz3A/69KEG+QJWuNl4N2YQlc
	/2KItY8VAZ4CBHTMMC2XfGmTs2+xSI1AOV9WWCakgYoBKVKffyppwDfLlN/TrlLnhDxlRnT48df
	CA/dnvWjLoj0uyYWB3Uv8+BYtl3mNL7yLr2HSwxpWgsyrJOcURwMzc437ygUYMxc6eWij8OJpr9
	jR6QOEPv8vAWjc2Nm45rNGcmMIWm1zoqdPi9VpIFpO0SX0uz+DI1U1AMyafwhUfaQhWJtVVJ26U
	ea2+/htPw4TyZ3iYg6Hjzs89ybUQzmQzR1lrjeLtDqU+IIZMZ74GOvJFUc6Q7K4xZbNYbknvZIg
	+OjKsFja01irjmaQ+iSNpHTJBlIWVxDZvE3Eixzk/CoW9gNqmRsH76pzNX8ZNP1rnF7X9Q5IhhL
	Ux08uYr3rpqvgpcTwf5dEYmnEoeHH6q7UesaJQtn/c4EuyA=
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbeb603179mr52476955e9.0.1796398979998;
        Fri, 04 Dec 2026 07:42:59 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm63147535e9.5.2026.12.04.07.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:42:59 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	bpf@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 0/6] bpf: Use the xattr kfuncs on six more inode hooks
Date: Fri,  4 Dec 2026 15:54:30 +0000
Message-ID: <20261204155438.1413411-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A BPF LSM can keep labels in security.bpf. xattrs and check them in
its hooks. For example it can refuse a new entry in a labeled
directory or an ACL change on a labeled file. The xattr kfuncs may
sleep, so only sleepable programs can call them. But inode_mkdir,
inode_link, inode_set_acl, inode_remove_acl, inode_file_setattr and
inode_copy_up are not in sleepable_lsm_hooks. Also the hooks which
create an entry get the parent directory as an inode, and there is no
kfunc to read an xattr of an inode.

Patches 1-3 fix deadlocks of the bpf_ima_inode_hash() and
bpf_ima_file_hash() helpers. Both take iint->mutex, which IMA takes
before the inode lock. So the helpers can deadlock on hooks called
with the inode locked. Patch 1 adds path_chmod and path_chown, which
are called with the inode locked, to d_inode_locked_hooks. Patch 2
doesn't allow the helpers on inode_getxattr and inode_getattr, which
are sometimes called with the inode locked. Patch 3 doesn't allow
them on the hooks in d_inode_locked_hooks.

Patch 4 lets sleepable programs attach to the six hooks. The ACL and
file_setattr hooks are called with the inode locked, so they go to
d_inode_locked_hooks and the verifier replaces the setters with the
_locked variants there. On inode_copy_up the setters are refused: the
caller holds the copy-up lock and a setter would wait on it. The IMA
helpers are refused there too, since IMA may copy up a file while it
holds iint->mutex. Patch 5 adds the bpf_get_inode_xattr() kfunc.
Patch 6 tests both.

The other way to read a label of the parent directory would be to
make dentry->d_parent a trusted pointer. But it would be trusted on
every hook, and many hooks don't hold the lock of the parent. There a
concurrent rename can move the dentry and the old parent can be freed
while a sleepable program still reads it. The dir inode is passed to
the hook by its caller, which holds it for the duration of the hook.

Some deadlocks stay open, robots will report on them, but they're not
introduced, and are out of scope of this patch series:

  * A program on inode_getxattr may call the setters while EVM holds
    the inode lock to update security.evm. Refusing the setters there
    would break existing programs: the selftest of the setters uses
    this hook.

  * IMA reopens a file which isn't open for reading to hash it, and
    it holds iint->mutex while it does. So a file_open program which
    calls the IMA helpers can deadlock.

  * A program can get the executable of the task with
    bpf_get_task_exe_file() and pass it to the IMA helpers. A stacked
    filesystem may call hooks like file_open or inode_rename while
    the inode of that executable is locked.

(These need a fix in IMA or in the IMA helpers rather than in the
lists of hooks.)

v1 -> v2:
  * Add patches 1-3 which fix deadlocks of the IMA hash helpers
  * Don't allow the IMA hash helpers on inode_copy_up (patch 4)
  * Read the xattr through a hashed dentry if the inode has one
    (patch 5)

v1: https://lore.kernel.org/bpf/20261203134411.1092433-1-a.s.protopopov@gmail.com

Anton Protopopov (6):
  bpf: Add path_chmod and path_chown to d_inode_locked_hooks
  bpf: Don't allow the IMA helpers on inode_getxattr and inode_getattr
  bpf: Don't allow the IMA hash helpers on hooks with the inode locked
  bpf: Let sleepable LSM programs attach to six more inode hooks
  bpf: Add a bpf_get_inode_xattr kfunc
  selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks

 fs/bpf_fs_kfuncs.c                            |  55 ++++++++-
 kernel/bpf/bpf_lsm.c                          |  18 ++-
 tools/testing/selftests/bpf/bpf_kfuncs.h      |  11 ++
 .../selftests/bpf/prog_tests/fs_kfuncs.c      | 107 ++++++++++++++++++
 .../selftests/bpf/progs/test_inode_xattr.c    |  89 +++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  13 +++
 .../selftests/bpf/progs/verifier_vfs_reject.c |  22 ++++
 7 files changed, 313 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_inode_xattr.c

-- 
2.43.0

