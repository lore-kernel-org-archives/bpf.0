Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284040;
	b=SNkobcNrjyo1GkZl09aEBVQi8Gdkk4QIwr68hL06q8W4Fv8SEHm9pSmq2Bg47mqP7N1S
	 DY+yNDVylBsJZIgOPX/eELVx13BrfyTcnIATxiXTnMp9fXuzfq7O+du2XNJrS/BjTat+U
	 p9NO8FcslCT4S/ebCJzfgxuR9BAh9ZQXJ17Yzf/6Ua1td3+9ZiCp2R7jbdCat5YskZEpH
	 2tZagqeUdDPN6oFPYs7CiqsXq45tHAeE/R1Au+MCDDV2DMwARzs8Tl7JrqW8CjbnvYhMo
	 S3l8Crvq6T/8WjWvnuhsADWD7yaQVLSw9Eu3XEbGpJurQyAaAvmSfr81FWaT/aAcY0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vP1O3xKkt+uZGwlEm+EEMNtSguAJ+cOHMs2O8ujvVfI=;
	b=RRHlKcp63TQ4M49mILWVLl0zZk2s+/mvam5CCYveYrAUfaHR+foeId/Va+ZkxTUiiAtq
	 IWk0NAPED9BovXdM2ObnmKN9DOKKIAqGITqYG+26OA6aF//0e2SR+7oKfggo7Tizii0IK
	 glfzCZNE2Q1YPC3v6fWaCbjW4q6G/10mMqOz1AlC+5+RQfiUHMw95TgEv2oAj5dSAELXy
	 Q5M/FNLulWjptgaUaSKC0TQ/URTWavJP6ap/sUKyTMxVymAhglLZ8OafN+TsdNcZwNSPT
	 iRx+iZecRBmX4HdZJcURZ8tNeKnwuGdItqjveWU0x71dx639g/pMkU+lJWOGpBH5xPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOiXjptP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9CE7606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOiXjptP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866E21F00936;
	Mon, 14 Dec 2026 21:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284040;
	bh=vP1O3xKkt+uZGwlEm+EEMNtSguAJ+cOHMs2O8ujvVfI=;
	h=From:To:Cc:Subject:Date;
	b=LOiXjptP2Hsr9iWvLbD8fQFNNeiXi2c16+E+yqnuWeaqmaDXDeaF4EX6xs+HEXOfw
	 BOeXGuMpQOaXBUnhay5bm+WPnBYmE08aXAeuzUaP/9y9LBktOun3mUvkokKdM3H2Pa
	 AVO5gZfCWc8UDEQW+rqIEziDeZ8Z1biaTXdHUYriHh5l1MF2QTgeECqapjrQQzl30m
	 IoiD2X2CCICKSbsfFgQtNeIRxMfyNrVByVW+F4UwaDORWwvlx1i4sdoBAnv9dcWBeD
	 cWWbZWMQ45ue/CrVg0ubBIHuiVd2J2LfzBtWK5+Y8fiTfy0shNQwZfYq2yHS1FDE7k
	 h9+7RCKhvH23g==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCH bpf-next 0/6] bpf: Extend BTF_KIND_LOC_PARAM address
Date: Mon, 14 Dec 2026 22:33:44 +0100
Message-ID: <20261214213350.856157-1-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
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

hi,
this patchset extends the BTF_KIND_LOC_PARAM address location, so
pahole can describe more parameters of inlined calls:

  - the address can have a name, which is the ELF section the offset
    is relative to. That's needed for kernel modules, which are
    relocatable objects whose sections are loaded separately, so
    there's no image base to add the offset to:

      [19] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'

    A type without a name keeps the current meaning (offset relative
    to the image base), so there's no change for vmlinux. The name is
    still rejected for all the other locations.

  - the address can be dereferenced (BTF_LOC_PARAM_DEREF), for
    parameters that are values of global or static variables, so
    the parameter is read from the memory at the variable's address:

      [11] LOC_PARAM '.bss' size=4 flags=0x16 vlen=2 values='*(address .bss+0x20)'

    As with the register dereference, the size is the size of the
    value stored at the address. The section name is allowed for
    the dereferenced address as well.

On top of the kernel changes (patches 1-2) the patchset adds:

  - libbpf btf__add_loc_param_named function to add the address
    location with the section name (patch 3)
  - bpftool support to display the section together with the offset
    in the LOC_PARAM, LOC_PROTO and LOCSEC output (patch 4)
  - bpftool btf dump selftests for both encodings (patches 5-6)


The 7.4 kernel rejects both encodings, so BTF generated by pahole
with the follow up patchset (not posted yet), which stores the module
address location as section name and offset, will fail to load there.

It's too late to get this into 7.4, so the patchset is based on
bpf-next, and the two kernel fixes (patches 1-2) carry Fixes tags
and Cc stable so they get backported.

thanks,
jirka


---
Jiri Olsa (6):
      bpf: Allow section name for BTF_KIND_LOC_PARAM address
      bpf: Allow dereference of BTF_KIND_LOC_PARAM address
      libbpf: Add btf__add_loc_param_named function
      bpftool: Show section of section-relative address location
      selftests/bpf: Add section-relative address to bpftool btf dump test
      selftests/bpf: Add dereferenced address to bpftool btf dump test

 Documentation/bpf/btf.rst                                 | 16 ++++++++++--
 include/uapi/linux/btf.h                                  | 10 +++++++-
 kernel/bpf/btf.c                                          | 16 +++++++++++-
 tools/bpf/bpftool/btf.c                                   | 23 +++++++++++------
 tools/include/uapi/linux/btf.h                            | 10 +++++++-
 tools/lib/bpf/btf.c                                       | 39 +++++++++++++++++++++++++----
 tools/lib/bpf/btf.h                                       |  3 +++
 tools/lib/bpf/libbpf.map                                  |  1 +
 tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c | 40 ++++++++++++++++++++++++++----
