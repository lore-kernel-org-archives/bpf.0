Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039907;
	b=XIDosLadeecZbeLrcbunQb1WWSKBupkwz5FjKs99MapF8A6bEE3rTCkcboxOANOWcerf
	 o7deqdijmHnPBpQ8ArtFvTFW72CFh16JBXs7H/fXuzX6AlA13LDStjUXmipmG4P+e51Uv
	 /RhJhJ/bkdjHF1tZ6ZsKJG2mtVB44kEDfGo1IckhuLTYxXEhGDJ8guJyHOZvzC6jnLB5i
	 H6ok0Umf/BbPOglfxoa86LoGFowrnukLsIYDBiQHbjNIhV11ojbsCxYRe8fGZWszLX9KX
	 D/gE/bOmweB8ItH2247K2hliS+gfGZUAGdrgCTYPZhw3fjKqc/HsLbBXuHE22ysIXZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039907;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc;
	bh=QqgNEa7kbDD2XNllhtjqWDcM6MA8bXMPqff71/L9qO0=;
	b=b120NCXGfQYcQJEYOiBCkMNYm6ajAksYIYEhbr2TT2KKigjvaZaA75NRNIPkdGvc0Z9S
	 /d8P8hACqrnEKzNoQ1OImXow2ZdgceLod1OvPXTFtBhYVdbrW3b5pJC17Ho+Kzr2l+sXe
	 r0E0Rv8sbB8nI8rv3BYdh0DBXa+6IYCbLQBhcdaQFujUgUfwdLrahQOVeK0j0hBVXJ/q+
	 H8WLWyCT5PDYdK61GR5fNirjr+U7+f+JbB8sBV38hebqxL2IK4BSlo0k8u9EuTYhCcTQ4
	 qHKiSRO164M7Mr9reLkDEE95rL+Os0G2w0eXpp6lR0oe2h8o3/Ybkrfwksivfxl2cJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=lyBpWPI0;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36D1606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36D1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=lyBpWPI0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796039902; bh=3lFl0OYHVQhmpR7D1eiXmYWJHqKVu77IopGD7q/Enfg=;
	h=From:Subject:Date:To:Cc:From;
	b=lyBpWPI0s5NA8eN7gQmBgAn25f5hFaT40UTViNjWnX40FBb8xV3zFw3r3ygWFN00m
	 lN1zb+x/b7R1kwQa9vHn86AP+0Ftqfmaalwo3u0iYNDVTyidR95tzV75QwHuOpz0b2
	 +T3J9NMb3eSG0XUe9lbr+rLtZbfy2e0Ru+Iicohe45G6x6qLEmnhttim3R736WdX/x
	 5KthBkrqyvDlw7fEJ2ErK2QedFRTM6jesjyClqX921I0FZz05TkYc8+fahpJG8VZ3K
	 EVVbZkO5mKV5AISn33ZXey1U6Kvj3eUf3yT60H5jBM7+SsxdPRuaQX6mr9+ECSv/zc
	 TZw3S6ELK9XtA==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH bpf-next v5 0/6] Improvements to access module BTF with
 bpf_token
Date: Mon, 30 Nov 2026 12:56:47 +0100
Message-Id: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43OwW6DMAwG4Fepcm4mxyYEdtp7TDuUYNq0FVRJF
 jFVvPtCdlh7QOrR8v9/9l0E9o6DeN/dhefkgpvGPOj9TtjTYTyydH2eBQLWCqCW3W2Qnq+HWR4
 5ypHnmBOy7gF1Q8TMRuTuzfPg5uJ+irWyBsXX3yZ8d2e2cWXX7MmFOPmf8kJSpVGuKdQb15KSI
 KtWGY1obGOHjzhd+K2/lAsJH42tjxNmA6jlFo02Q2ufDXrJoGwQNax6AmPYPBvVg0GwZVTZaMA
 wdpqsRfw3lmX5BdKFGBGgAQAA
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
token loading is done on object creation instead of on load, and passes
in the token when iterating BTF objects in the kernel, fixing issue (2)
above.

The change in patch 4 temporarily breaks the token selftests because it
relies on the old behaviour. Patch 5 updates the selftests to fix this
up. Finally, patch 6 adds a new test that checks that we can attach
fentry programs to module functions inside a user namespace, which was
the original issue resolved by this series.

Signed-off-by: Toke Høiland-Jørgensen <toke@toke.dk>
---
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
      libbpf: Add bpf_btf_get_next_id_opts() function
      libbpf: Move bpf_object_prepare_token() to object creation
      libbpf: Pass in token_fd when iterating kernel BTF objects
      selftests/bpf: Explicitly disable token in token/obj_priv_freplace_prog_fail test
      selftests/bpf: Add test for attaching fentry to a module with bpf_token

 kernel/bpf/syscall.c                            | 72 ++++++++++++++-----------
 tools/lib/bpf/bpf.c                             | 24 ++++++---
 tools/lib/bpf/bpf.h                             |  3 ++
 tools/lib/bpf/libbpf.c                          | 23 +++++---
 tools/lib/bpf/libbpf.map                        |  1 +
 tools/testing/selftests/bpf/prog_tests/token.c  | 53 ++++++++++++++----
 tools/testing/selftests/bpf/progs/priv_module.c | 15 ++++++
 7 files changed, 136 insertions(+), 55 deletions(-)
---
base-commit: b7a509bd447085118d03dd962d2cca308e283b57
change-id: 20261006-bpf-relax-get-next-id-6d025833eee7

