Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038054;
	b=nyeNNKbzoaU0HJLqLhhqBXWyZDJ4NCakB27NuceaPLUzV7fjFHsDA69Xm71aFm+Nbroc
	 F5uUZEMM8JTrbSYEkr0lnkfoq0sa3zsT0CLjVFqk4eOAo1A2gNgFdGETPqAJ+FfTdorM7
	 ZIiKyb7Xdk4pMFE0StRAyBuUOfejJahUsthk3WDi11+PueKxmFllTGeVO+xZ8SDSP60ZQ
	 48lI6I6zRIEmIfXhkeoECVGDuZVhNrllcKNXlHS6LiZIyMZNZl5Snau8g0YzyogVcTC5l
	 8IvSsxXJHykAR7eXOe+MEY8yfEsMmnKQBgB0MjM7BA7PHxzclukn1Z6AXA7nIksFHgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038054;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc;
	bh=KYAhQ253IvU9Ne6ESRMkC0hu254ykFqLXYuFLc9hRJY=;
	b=j/50gKr3GMw7L+IwDD6+jOAito1WTSJ37tUaVSh85vI3xYHchR2hujRMTGMIHfVo9Qww
	 /ArmOg7+eVFNV/yfiQa/jIZdKZvg5ESzNFAGUGhwx7qoCFFGqbwCfrhk2HIupUFljzmsh
	 aMSrBRzP2QgjuXmrMGyCFr/vqkoQiGg4WnAiK8GYp23LcrNSLbFppPG9jJtMWQDT25pRC
	 8QvVrxXfzg0cZFLpD8BOTLiqFdWkqlnunzNDHW0WOq9pCyVoTlgq3LGXGkZRGtq43kuYh
	 AxgaDEfTd7Vpmpoj2vpXyqxpyG80MWMegs+Sr3Q4enk0ArVMEb5J0kBtgzGF6iOSGag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=bO4TMwdi;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEEA606A325
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 11:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEEA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=bO4TMwdi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796038043; bh=7vkyIzVBPFWiz7lifIMWp1QqQUif8O2WpNiYFlNc28c=;
	h=From:Subject:Date:To:Cc:From;
	b=bO4TMwdijPc00GF+ul+qPhlaV7x42zzyRlI3ATYAQlJ+yPDK0JcEdC4kR6uXBuk1p
	 IrGpA3TEqSUssD1y0BxNLyZtpHT2i/5ClLH6i8sKeTbU5DtxrnJm29PVtW0rWaGRvA
	 DcM43LE3qmExQQEimOEzzf0oBVzvFpQFaQ7fFg2AWDXropE1lQwL/iSFyrA7IpGClZ
	 sCM1x1vzyqTw6V2QPQtlL3ZTfH0tYry6btjDg6Di8FrwHytp9nL4NE6ZUaNSCVttIQ
	 LqE8yxLhr9sXSgTg/w4B8DQJUI2Xal2wgRgasSZsq1QJkDb0jNfTPDS6uY7kGOnf9m
	 YDpwbqqHFQ+bA==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH bpf-next v4 0/6] Improvements to access module BTF with
 bpf_token
Date: Mon, 30 Nov 2026 12:26:57 +0100
Message-Id: <20261130-bpf-relax-get-next-id-v4-0-807e2b53cc22@toke.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ7CIBREr2JYi4GPLcWV9zAuFD4taloDSGpM7
 y7FhbowcTmZmTfzIAG9w0A2iwfxmFxwQ5/Ferkgujv0LVJnsibAoOaM1fR4tdTj5TDSFiPtcYw
 5QWvDoGqEQERJcvfq0bqxcHdkrsxBsn854XY8oY4zds52LsTB38uFxEujrHGofqwlThldKy4rA
 KkbbbdxOOPKnMtCgk/Gr8cJMoMJhQpkJa3S3wzxF0NkhhANciOYlCjfjGmanuk+THRcAQAA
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
 tools/lib/bpf/libbpf.c                          | 20 +++++--
 tools/lib/bpf/libbpf.map                        |  1 +
 tools/testing/selftests/bpf/prog_tests/token.c  | 53 ++++++++++++++----
 tools/testing/selftests/bpf/progs/priv_module.c | 15 ++++++
 7 files changed, 136 insertions(+), 52 deletions(-)
---
base-commit: b7a509bd447085118d03dd962d2cca308e283b57
change-id: 20261006-bpf-relax-get-next-id-6d025833eee7

