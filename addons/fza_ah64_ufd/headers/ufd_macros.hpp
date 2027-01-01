#ifndef FZA_AH64_UFD_HEADERS_UFD_MACROS_HPP
#define FZA_AH64_UFD_HEADERS_UFD_MACROS_HPP

#define UFD_CHAR_WIDTH_VEC 0.064
#define UFD_CHAR_WIDTH (1/35)
#define UFD_CHAR_HEIGHT 0.1
#define UFD_QUOTE(X) #X

#define UFD_LINE(N) \
class Line##N : Line0 \
{ \
    sourceIndex = N; \
    pos[] = {{0, N*UFD_CHAR_HEIGHT}, 1}; \
    right[] = {{UFD_CHAR_WIDTH_VEC, N*UFD_CHAR_HEIGHT}, 1}; \
    down[] = {{0, (N +1)*UFD_CHAR_HEIGHT}, 1}; \
}

// A crew station's triangle on a radio row, pointing away from the identifier's side it stands on
#define UFD_MARK_POINTS(ROW,TIP,BASE) \
    {{TIP, (ROW + 0.5)*UFD_CHAR_HEIGHT}, 1}, \
    {{BASE, (ROW + 0.5)*UFD_CHAR_HEIGHT - 0.028}, 1}, \
    {{BASE, (ROW + 0.5)*UFD_CHAR_HEIGHT + 0.028}, 1}
#define UFD_MARK_FILLED(NAME,COND,ROW,TIP,BASE) \
class NAME \
{ \
    condition = UFD_QUOTE(COND); \
    class Shape \
    { \
        type = "polygon"; \
        points[] = {{UFD_MARK_POINTS(ROW,TIP,BASE)}}; \
    }; \
}
#define UFD_MARK_HOLLOW(NAME,COND,ROW,TIP,BASE) \
class NAME \
{ \
    condition = UFD_QUOTE(COND); \
    class Shape \
    { \
        type = "line"; \
        width = 2; \
        points[] = {UFD_MARK_POINTS(ROW,TIP,BASE), {{TIP, (ROW + 0.5)*UFD_CHAR_HEIGHT}, 1}}; \
    }; \
}
#define UFD_MARK_L_TIP 0.0326
#define UFD_MARK_L_BASE 0.0526
#define UFD_MARK_R_TIP 0.0786
#define UFD_MARK_R_BASE 0.0586
// The value is 3 x the player's crew station + the other one, each 0 none, 1 hollow, 2 filled
#define UFD_RADIO_MARKS(ROW,VALUE) \
class Marks##ROW \
{ \
    UFD_MARK_FILLED(OwnRts,VALUE>5.5,ROW,UFD_MARK_L_TIP,UFD_MARK_L_BASE); \
    UFD_MARK_HOLLOW(Own,(VALUE>2.5)*(VALUE<5.5),ROW,UFD_MARK_L_TIP,UFD_MARK_L_BASE); \
    UFD_MARK_FILLED(OtherRts,(VALUE>1.5)*(VALUE<2.5)+(VALUE>4.5)*(VALUE<5.5)+(VALUE>7.5),ROW,UFD_MARK_R_TIP,UFD_MARK_R_BASE); \
    UFD_MARK_HOLLOW(Other,(VALUE>0.5)*(VALUE<1.5)+(VALUE>3.5)*(VALUE<4.5)+(VALUE>6.5)*(VALUE<7.5),ROW,UFD_MARK_R_TIP,UFD_MARK_R_BASE); \
}

// The radio selected for IDM, left of the triangles, RADIO 1 to 4. The value is 5 x the player's crew station + the other
// one. The player's is a block less a diamond and the other's is the diamond, so both together are the whole block
#define UFD_IDM_X 0.0135
#define UFD_IDM_W 0.0105
#define UFD_IDM_H 0.023
#define UFD_IDM_CORNER(ROW,AX,AY) { \
    {{UFD_IDM_X + (AX)*UFD_IDM_W, (ROW + 0.5)*UFD_CHAR_HEIGHT + (AY)*UFD_IDM_H}, 1}, \
    {{UFD_IDM_X, (ROW + 0.5)*UFD_CHAR_HEIGHT + (AY)*UFD_IDM_H}, 1}, \
    {{UFD_IDM_X + (AX)*UFD_IDM_W, (ROW + 0.5)*UFD_CHAR_HEIGHT}, 1} \
}
#define UFD_IDM_IS(VALUE,NUM) (VALUE>(NUM)-0.5)*(VALUE<(NUM)+0.5)
#define UFD_IDM_MARKS(ROW,RADIO,VALUE) \
class Idm##ROW \
{ \
    class Own \
    { \
        condition = UFD_QUOTE((VALUE>5*RADIO-0.5)*(VALUE<5*RADIO+4.5)); \
        class Shape \
        { \
            type = "polygon"; \
            points[] = {UFD_IDM_CORNER(ROW,-1,-1), UFD_IDM_CORNER(ROW,1,-1), UFD_IDM_CORNER(ROW,-1,1), UFD_IDM_CORNER(ROW,1,1)}; \
        }; \
    }; \
    class Other \
    { \
        condition = UFD_QUOTE(UFD_IDM_IS(VALUE,RADIO)+UFD_IDM_IS(VALUE,5+RADIO)+UFD_IDM_IS(VALUE,10+RADIO)+UFD_IDM_IS(VALUE,15+RADIO)+UFD_IDM_IS(VALUE,20+RADIO)); \
        class Shape \
        { \
            type = "polygon"; \
            points[] = {{ \
                {{UFD_IDM_X, (ROW + 0.5)*UFD_CHAR_HEIGHT - UFD_IDM_H}, 1}, \
                {{UFD_IDM_X + UFD_IDM_W, (ROW + 0.5)*UFD_CHAR_HEIGHT}, 1}, \
                {{UFD_IDM_X, (ROW + 0.5)*UFD_CHAR_HEIGHT + UFD_IDM_H}, 1}, \
                {{UFD_IDM_X - UFD_IDM_W, (ROW + 0.5)*UFD_CHAR_HEIGHT}, 1} \
            }}; \
        }; \
    }; \
}

#endif
