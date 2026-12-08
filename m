Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738408;
	b=LZFP9ibgLFQ06vzdP2i3ukDkrraHiMAYp0FGLJrKE1EoyWyIKpyW0wTxKTX3lBTamqju
	 iKhK8/Ii7c0fEv1xFtEmJopLES6RJdVqrB3OhaPuPxg3CmHmicp0lA4+Q0QC4fawr7hGY
	 kREazCPVct7bFujy8r62U46aeX0/KXYz6XsTGsC6o001DUxTs1/QprDSbFM19VMQwrUlh
	 TS9xeH/pKdvQp9uHL5j2IQHj7r7cZqXxqFvbfNXNvrBR+26PU0dTf7OFpcS+J8v5/rNw+
	 fSCkdRZhyVcBLGWomtyVNYA1HY9ZOG6oGOTPpdMRCxIrgO/TDfEInet2DxBbOzbkB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738408;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc;
	bh=bSmNJq9H+s2s9n9hfhs2Q9d3JjoY03kUDks2Ltk72S0=;
	b=RMPu9im9xk0tiUUaD/dLVaFjuAWALnm/LlUz70cV5aAwisLthEnfOFh0lacQyVJa5QiJ
	 BSoCzgTKoh5luRYE7m8jLLY2rJe3wh4IO5wrNZNt69Hw4FljioaPLzEzL9ARg16vwhz/q
	 5PEbEmYy1hnmRNpk7HyZ0VnJZ2nRddJSDH/YjrY3dY7G1qS7nprrn5txCXcQhKY5ZPDzS
	 hjo8oFq8G5rX0DS06JWuUXevv9GeBT5opx8P1Bo1uzChlePfLjJ88J9nwuWQ43b602uwD
	 7HFtYvt5bk9Y/NwJikDRsEBkoxcb2CvusNjecEa7BXeKHn1C9wycDo/HYnOxIpM3ebQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=w9X0PWAE;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01891606A335
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 14:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01891606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=w9X0PWAE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796738404; bh=z2h8vxpTc+wCjUM+0OBJ72NTTNOHS/OtANsa4eeu2dA=;
	h=From:Subject:Date:To:Cc:From;
	b=w9X0PWAEPmMC/8KkFtCeB2xIF2xIE7qaHmf5bNrS6MU5hz0kWwNu2pJiAU8cN2sea
	 VBoyRed8lokrzbDwSP1yZNjKoVfVFoX8FEFaadSjQ8rzIVXk8Z7Qeg+Uga1OT5kvJO
	 u6XuZ3vJMT53oolJm0yuy2IvtP/1Jkv6C83H6kzvAMw2S8ALlthuZ96XeZfuVNV62R
	 nMzigepx0Wweb2ooC8j4pwP369oP5E31em9dB2+49/fKLxoby1Bt+OK3fHn6rny+08
	 AAb7hOZWjoQpSEnpLwew8zhKoe1FP6P/guH1G2eD6cUTUo++Lv1n2GJ5ToQLeP4BUK
	 kTFGufvhJA7sw==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH bpf-next v6 0/6] Improvements to access module BTF with
 bpf_token
Date: Tue, 08 Dec 2026 14:59:33 +0100
Message-Id: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PQW7DIBAF0KtErEsFgwE7q96jysKGcUJT2REQ5
 Cry3Qt00XhhKcsR/78ZHiSgdxjI8fAgHpMLbp7yoN4OxFz66YzU2TwTYKA4Y4oOt5F6/O4XesZ
 IJ1xiTlBlGchWCETUJHdvHke3VPeTlEoJktPfS7gPX2hiYUv24kKc/U89IfHaqNs4yJ1tiVNGm
 45rCaBNa8aPOF/x3V7rhgTPxt7FCbLBRIcdaKnHzmwN8ZIhsiFEi9wKpjXqrdE8GYLtGU02WqY
 RBimMAdga8iVDlr/0UjI9mMYq/DfWdf0FvCLUUOQBAAA=
X-Change-ID: 20261006-bpf-relax-get-next-id-6d025833eee7
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>
Cc: bpf@vger.kernel.org, 
 =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>

This series helps seamlessly run an application inside a user namespace
with a bpf_token delegation. The need for these changes was discussed at
my talk at this yeas's LPC:

https://lpc.events/event/20/contributions/2441/

The problem the series aims to fix is one we discovered while developing
the bpf-rbacd application discussed in the talk: when delegating
permissions with a bpf_token, a libbpf-based tracing application works
seamlessly when it is attaching an fentry program to a function that is
in vmlinux, but fails if it tries to attach the same program to a
function that's defined in a module. There are two reasons for this:

(1) When trying to find the BTF ID to attach to in the module, libbpf
    uses the BPF_BTF_GET_NEXT_ID command for the bpf() syscall, which
    requires global CAP_SYS_ADMIN.

(2) Even with the issue above fixed, libbpf does not have the token
    available at the time it does the BTF iteration.

The first patch relaxes the kernel's permission check to make it
possible to iterate BTF objects with bpf_token permissions, fixing
issue (1) above.

Patches 2-4 changes libbpf's behaviour around accessing tokens so that
token loading is also done when setting an attach target, and adds the
token when iterating BTF objects in the kernel, fixing issue (2) above.

The change in patch 4 temporarily breaks the token selftests because it
relies on the old behaviour. Patch 5 updates the selftests to fix this
up. Finally, patch 6 adds a new test that checks that we can attach
fentry programs to module functions inside a user namespace, which was
the original issue resolved by this series.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
Changes in v6 (all from Andrii):
- Lazily load token in bpf_object__set_attach_target() instead of on load
- Change exposed API function to a generic bpf_get_next_id_opts()
- Separate out the check and return when passing a token fails
- Link to v5: https://patch.msgid.link/20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk

Changes in v5:
- Update commit message to match the changed code in patch 4
- Remove now-redundant check for obj->gen_loader in patch 3
- Link to v4: https://patch.msgid.link/20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk

Changes in v4 (all suggested by Alexei):
- Reuse the check from BPF_BTF_GET_FD_BY_ID, so that the *_GET_NEXT_ID
  checks become token_capable(CAP_SYS_ADMIN)
- Only add one new getter function to libbpf (bpf_btf_get_next_id_opts)
- Don't retry in load_module_btfs() if the kernel rejects the token,
  just treat it like an EPERM (returning 0).
- Drop the patch that automatically sets BPF_F_TOKEN_FD in bpf_btf_get_fd_by_id_opts()
- Link to v3: https://patch.msgid.link/20261126-bpf-relax-get-next-id-v3-0-338e1d3077e7@toke.dk

Changes in v3:
- Update the comment on CAP_BPF in capability.h to match the changes.
- Unset obj->token_fd in bpf_object__gen_loader().
- Remove redundant bpf_object__prepare() in succesful test and update
  comment.
- Link to v2: https://patch.msgid.link/20261126-bpf-relax-get-next-id-v2-0-039e92757f9c@toke.dk

Changes in v2:
- Pass the right struct name to OPTS_VALID in bpf_get_next_id_opts().
- Add the new symbols to the right libbpf version section.
- Reorder permission checks in load_module_btfs() and check for EPERM
  after bpf_btf_get_fd_by_id_opts().
- Assign empty string to the bpf_token_path instead of '\0' to disable
  the token.
- Rebase on newest bpf-next.
- Link to v1: https://patch.msgid.link/20261125-bpf-relax-get-next-id-v1-0-49175227c8cf@toke.dk

---
Toke Høiland-Jørgensen (6):
      bpf: Allow BPF_*_GET_NEXT_ID permission checks to pass with bpf_token
      libbpf: Add bpf_get_next_id_opts() function
      libbpf: Call bpf_object_prepare_token() when setting attach target
      libbpf: Pass in token_fd when iterating kernel BTF objects
      selftests/bpf: Explicitly disable token in token/obj_priv_freplace_prog_fail test
      selftests/bpf: Add test for attaching fentry to a module with bpf_token

 kernel/bpf/syscall.c                            | 72 ++++++++++++++-----------
 tools/lib/bpf/bpf.c                             | 28 +++++++---
 tools/lib/bpf/bpf.h                             |  3 ++
 tools/lib/bpf/libbpf.c                          | 26 +++++++--
 tools/lib/bpf/libbpf.map                        |  1 +
 tools/testing/selftests/bpf/prog_tests/token.c  | 53 ++++++++++++++----
 tools/testing/selftests/bpf/progs/priv_module.c | 15 ++++++
 7 files changed, 147 insertions(+), 51 deletions(-)
---
base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
change-id: 20261006-bpf-relax-get-next-id-6d025833eee7

