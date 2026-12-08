Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753102;
	b=bGexJrpRsaG3BWQ9rfBZv8wCJj9QStCjMeQn55bTJoBrypLLnRUz7i895tfn5BnlEe78
	 6GP1m1sAMog7Vlo43J5Ch9zhPgZwWsI4yCN6r09d077hSY8Yv0HBl9605KzJvQuyeIlPE
	 TK6/k09a822ZFBs1MHCLq8giC/i4r6dlWTuak4UbPBvwJWQKmvH8SjFsvvHI9s19o4OnP
	 c6TUjYLTJFudUEJQxR4G5BTz2Voj5Y8SoGHTk70SbkupLO7Lt4BiCbfLh+QVF+IK5ken9
	 d+fLqaTOl9MmeuR2ZviBkTiJ744qoQiplHrnYiOT9N9AeiZvpxq/8coBU0Bjqp5eCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753102;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc;
	bh=hb7svFbdz9BCi17sNTYLLoSTSBLb3+7STzkeKjsS03M=;
	b=4XxostwZJCPN2+ezRYezXEjEa4Ba+LYljswAUCRWInpVCATwv1ZqkrIIqU3MNM2UOadA
	 cwOMq+JgiP6Rl+ATTqxnW0oTaFRJ2fXO4hhLYppijNCXFTtvSsTXkoUdg3w8Yi5He6x/5
	 GuxArGUOt4ZomoWNe1t8yWk13k84XJkRnq9yaCqOIYS7AbxHcjL5xaVEXdH6AXrKwB7cK
	 TlKIwL4so9lTNJvtwx8oxwaGpAmpEl4tKA0ZYzSd0NlFyc7bVYHkkNF5yNb6TrhGXg+4G
	 lLyYenuDioPMYEwplSuK8tgiE+TxBbnZsPnZlfY+sh4Lfg11XSBo3oTJCDuAMXATLqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=MjKgRshZ;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B6F606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B6F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=MjKgRshZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796753099; bh=i33eiz+E8pPrKMoD0RK5kmRzjtxJQ9jCVVZl1gvCfCg=;
	h=From:Subject:Date:To:Cc:From;
	b=MjKgRshZ2hIZrXLiSYf5H4xGGnl1etnM503TU1L/l7Iy4b3IBTBKECOmHO6ek43+G
	 VzbYp7kgSIffUHcFmykBUs1j971fzm/8l1F7q0vrewJYc2xBYAEIvVsZzvYLloVO8c
	 psmHsz+Ji/WRrkb2zK+ae+g0yOf5I52CA1KLN9LfDVB26ueumoXSiwXpbPcDsGV0KE
	 WTgXa8775rdF341vE+wk43vr2bVqUGMZNWylFgIXL5xBcOnATYl7scsIb7Sq9UW1DY
	 5cf7LM6UOqvgGDhUCvo2PstjHPk6FPudMn0a3kcaQ3fZbdsFzWw2OqtEtw/mRp1RRZ
	 8KX6zlHGjtvzQ==
From: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Subject: [PATCH bpf-next v7 0/6] Improvements to access module BTF with
 bpf_token
Date: Tue, 08 Dec 2026 19:04:55 +0100
Message-Id: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43QwW6DMAwG4Fepcl4mxyFx6GnvMe0AwbRZJ6gIi
 5gq3n2BHQYHpB6t/P5s5yEiD4GjOJ8eYuAUYui7XNDLSfhr1V1YhibXAgGtArCyvrdy4K9qkhc
 eZcfTmBPSNoDGac3MJHLvfeA2TKv7LpaWJSg+/l7id/3JflzYJXsNceyHn3WFpNaOdZpCczAtK
 QmyKBUZRPLOt29jf+PX5rZOSLg1jjZOmA3QJZdIhtrS7w39lKGzobVj1WggYtobxcbQcGQU2XB
 AjLXR3iPuDfOUYZZbKmOAal80lveG/TcQ3JFhs8GAqrCmdFBt/nSe51/RUtIdKAIAAA==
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
Changes in v7:
- Use libbpf_err() in bpf_program__set_attach_target() (Alexei)
- Rephrase commit messages in patch 3 and 5 (Alexei and Sashiko)
- Link to v6: https://patch.msgid.link/20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk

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

