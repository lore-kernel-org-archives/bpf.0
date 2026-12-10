Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910955;
	b=gBUZ3R4vgg239KtPi/wu2ERAxgzliSqUdQ9cy3Xx82sT0L7SdIVVX9Vt3QxThPm/HEgc
	 7A7C8NPZWCgRqzsW79ET+X0WtOP6DWgbt8U+ycV282lSZpum4gemJPKbuU6QkYZfG+EDp
	 22S0BdksOIfmJ0xOM6lB6RE6a+QCA9IrbQHy44OstlX0Isxw6gUkqdWphtDkYSsdJo+rY
	 A2RWq/DKx60LZSe1wbyOWuYTdOrVgxtkbdC70Ip1mJDPYwEuIMRuzzlHifn5sUCGd6nYF
	 /zEZwHf4APtOpu/Z/l9+sE3HThRstLEAzrylH7KBUBlQhoBgnInk28Tck8s6SDoI2tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QlJI7J7Xp4nCYLj03JuQVVi66QgMuhlhWSbLuLXOFnc=;
	b=pl3/kqdBTxrd2Ry42L+qlp/wAkH+5RNWT4yGRj0qiwma3GDiHmkdk09VPK31Q8JgCeOR
	 3y2fNIWjuDeO0UTRZFRpsvQ9A+5Sl/9bUqfGTHrlgAj2vh+Jl12f1LzGQhCdii0wjmZ7d
	 5T6KBHMYkcXGzVleAfUvHnZywnTBIRYK/ogv2FVD2PgUHjD52qeXzOonqfsWgJ8MfZndI
	 YCJ7g3fpHc4SpczTR5BhdZZNXhMZhHwovrENdEy8Wrf8R3QJvPoA9WGaMsTsEb1fstvhi
	 aqkmMy4ONI0gfw1cW3FOuPX5xQrqcsXnlBuWfSVhTz81dfLFeiKSLjSRhcuTIzHZLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPdMHJSv;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA7D606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jPdMHJSv
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso687375f8f.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 05:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910953; x=1797515753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QlJI7J7Xp4nCYLj03JuQVVi66QgMuhlhWSbLuLXOFnc=;
        b=jPdMHJSv4df7SCuvy9r15m8xRM0nXo7I8ndGuw6jyF0usLA8cphHcBxWHDH6+Sx/gp
         vfDYxRJLkz3nCB3xiIAkuOZr1OeuSeOXgvh6P56GoSNNAqWwsWd71MOLYS6PfygaHVwm
         jb4Lp7Tj2EJk3OBmunjbYn28ZB3uW9xuwA/sZ2LY7ctDbZzufcwLNgRSd2NduBC66pOQ
         6bVlVOQYGy6ieNLIl3unDt2o7LVC/bmrvj4JniYjoqVrn3lgOXKlyv5J6Rka3PBgXnf5
         SF+bXRhwyKlx/bF/qhsb0AkC4gZ5U0Q2N4wqqXShQ8siWj+wO7zyDzCnwW7hB+BC7Raa
         53DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910953; x=1797515753;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QlJI7J7Xp4nCYLj03JuQVVi66QgMuhlhWSbLuLXOFnc=;
        b=tWAgFqyKxiF53mhSrRO7YmoAWu86Ep4cYE/NLaE38eEDu8vDgZusHcIUDDYbF5j8vh
         6li8tryeiROcWiNxq444powNcjKRwv6FI8PnGq/fQQINdq4cUDTWv/2HhUvQLFM8rRKm
         dK5tcsJyCK9yxUjkImevEAeTEgpz5N0p7izW/eN14GdXrDDZet4Lx0KIp6T6lb/KAfJn
         pfwVrRxXzBM4PWTLbxRiC2Zq93KMiXLI7zOUlA26Ec2MLfIQwNrl2ATeYJcUQgNvoh2o
         s8H9KohQW775uyEpLXGKgT8VF7grTZdgy8kvoKO4C+4W+NP3hCNVZNPE+GAc9NMM0lZw
         PauA==
X-Forwarded-Encrypted: i=1; AL+hErH7vDmjop1yd4eHr65VdUWRRqp1qB8c5+A6fpbSPeJippz6SDMnhN0e0YT3JmtdUN0nr0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBJedW3ndfEykKqFO3RzklZ5rNaRb7c7QXLLF09QlPUelcMD55
	i6IOxFfxmor7XyLVBfKI2/rk/5XSZ14A2TM0z9gn7dTKN5z5C2gJzaaJ
X-Gm-Gg: AZFdTZekR1PqxKErqjEu8k0EeX0y8+wZkbxY0A3kLZF8hMEKxluh++2UIHsVoBGTl5J
	YfjlJG35GXtHHKWA0dJV5lsxCH2CZ7J13GJmYyr++RTi39tIV2uKEHgbFtFnA0idwOE54m/pX/b
	NURWK/XjRYiQYU+m0HGvbdpULgELJmJ6VNqqdKNmrVcnDSjXrG1Q+2bMO+hVgm3jaeIA0l3tJom
	kYN/hHk+Ji03u2hqyGSrF7zdjY8ptagRuyFt4g512hhV9G8mTYcxZLxhQCgK+/9DKEW+H6RlrSN
	HmYondTXhnXnCGOg7geFsVkBIFWq8hQWjcZRu4Td61neB95rnZtE8D0QSZw21JWaTOcjodpI9sq
	sg8IzfmduHpTqYr6gWT47iFYvvNT0aNV7gkyhFJfskRpKzkjo1I9eqAdfuZxbIlC8VaIEVv7ZWN
	TOrxxmBCCLdKIm5sgLUfos68WSPd1vEMumyKwhV+XCSyHZq3G17fwTI/0ixzU9exIpz1+JTxBIf
	r7HYEhnPYsQOn3iRQr0yK9DB1/FaC95UsBrOgZv7koaRMHhjU0s40tEVzowTnb5Cz/PufXTh9Wv
	3uMG9tlYZdVjLlkGRaJBRtk+UFcHK38H11DRSWKqGKaitH7MIfyKAplWz/DWF6UCwjZt
X-Received: by 2002:a05:6000:2304:b0:4dc:8859:5b17 with SMTP id ffacd0b85a97d-4e1ba0874bdmr5048468f8f.23.1796910952865;
        Thu, 10 Dec 2026 05:55:52 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm13307427f8f.36.2026.12.10.05.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:55:52 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: brauner@kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	bpf@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: [PATCH vfs.bpf 0/3] bpf: Use the xattr kfuncs on six more inode hooks
Date: Thu, 10 Dec 2026 14:07:29 +0000
Message-ID: <20261210140734.994655-1-a.s.protopopov@gmail.com>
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

In shirudo we need to attach sleepable BPF LSM programs to six more
hooks to read xattrs there: inode_mkdir, inode_link, inode_set_acl,
inode_remove_acl, inode_file_setattr and inode_copy_up. Just adding
them to sleepable_lsm_hooks is bug-prone: their callers hold locks
which some sleepable helpers and kfuncs take. An attempt to address
this leads to too many cross-subsystem changes. So patch 1 introduces
read-only sleepable hooks. Programs on them may read xattrs but may
not call anything which can take these locks. The six hooks are added
as read-only.

The inode_mkdir and inode_link hooks get the parent directory as an
inode, and there is no kfunc to read an xattr of an inode. So patch 2
adds bpf_get_inode_xattr(). An alternative is to make d_parent a
trusted pointer, but this is also bug-prone: it would be trusted on
every hook, and on hooks which don't lock the parent a concurrent
rename can free it. Patch 3 adds tests.

The previous series, which went to bpf-next and added hooks not as
"read-only":

  v2: https://lore.kernel.org/bpf/20261204155438.1413411-1-a.s.protopopov@gmail.com
  v1: https://lore.kernel.org/bpf/20261203134411.1092433-1-a.s.protopopov@gmail.com

Anton Protopopov (3):
  bpf: Let sleepable LSM programs read xattrs on six more inode hooks
  bpf: Add a bpf_get_inode_xattr kfunc
  selftests/bpf: Test xattr kfuncs on the new sleepable inode hooks

 fs/bpf_fs_kfuncs.c                            |  46 +++++++-
 include/linux/bpf_lsm.h                       |   6 +
 kernel/bpf/bpf_lsm.c                          |  36 +++++-
 kernel/bpf/helpers.c                          |  16 ++-
 tools/testing/selftests/bpf/bpf_kfuncs.h      |  11 ++
 .../selftests/bpf/prog_tests/fs_kfuncs.c      | 103 ++++++++++++++++++
 .../selftests/bpf/progs/test_inode_xattr.c    |  87 +++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  13 +++
 .../selftests/bpf/progs/verifier_vfs_reject.c |  22 ++++
 9 files changed, 336 insertions(+), 4 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/test_inode_xattr.c

-- 
2.43.0

